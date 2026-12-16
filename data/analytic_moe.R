# ==============================================================================
# Margin-of-error dataset and county metro-status lookup (for Lab 3A).
#
# analytic_moe_build(): the SAME tract estimates as data/analytic.R, each paired
#   with its published ACS margin of error (the "M" variables). Students compute
#   the MOEs of the two DERIVED rates (poverty, no-vehicle) themselves from the
#   count MOEs, using the Census proportion formula (provided as a function in
#   Lab 3A). The three subject-table percents come with published MOEs.
#
#   Units: count MOEs are in persons/households; subject-table MOEs are in
#   percentage points, like their estimates. All ACS MOEs are at the 90%
#   confidence level.
#
#   Negative values: in the TN 2024 tract pull, negative values appear only in
#   the subject tables, as -666666666 on an estimate together with -222222222 on
#   its MOE, in the same tracts (checked when this builder was written). They
#   are not data; num() turns every negative value into NA, as analytic.R does.
#   That leaves exactly the tracts whose estimate is missing in Lab 2A's
#   dataset with a missing MOE. A stop() below enforces that pairing.
#
# county_metro_build(): one row per county in the state with its OMB metro
#   status (Metropolitan / Micropolitan / Outside any CBSA), from the Census
#   Bureau's copy of the OMB delineation file (List 1). A coarse geographic
#   context for comparing uncertainty; joins to tracts by county_geoid.
#
# Writes data/processed/<year>/<slug>_tract_moe.csv and
#        data/processed/<year>/<slug>_county_metro.csv
# ==============================================================================

# OMB July 2023 delineation (Bulletin 23-01), as published by the Census Bureau.
# Check for a newer delineation file before a new academic year.
CBSA_DELINEATION_YEAR <- 2023L
CBSA_DELINEATION_URL  <- paste0(
  "https://www2.census.gov/programs-surveys/metro-micro/geographies/",
  "reference-files/2023/delineation-files/list1_2023.xlsx"
)

analytic_moe_build <- function(cfg) {
  acs_year <- cfg$acs_year
  if (is.na(acs_year)) acs_year <- find_latest_acs5_year(cfg$state_fips)
  message("Building estimate + MOE dataset (ACS 5-year ", acs_year, ") ...")

  base <- sprintf("https://api.census.gov/data/%d/acs/acs5", acs_year)
  in_state <- paste0("&for=tract:*&in=state:", cfg$state_fips)
  em <- function(codes) as.vector(rbind(paste0(codes, "E"), paste0(codes, "M")))

  det_codes <- c(
    total_population = "B01003_001",
    poverty_universe = "B17001_001",
    poverty_count    = "B17001_002",
    households       = "B08201_001",
    novehicle_count  = "B08201_002"
  )
  subj_codes <- c(              # same cells as data/analytic.R (VERIFY per vintage)
    uninsured_pct  = "S2701_C05_001",
    age65_pct      = "S0101_C02_030",
    disability_pct = "S1810_C03_001"
  )

  det  <- read_census_json(paste0(base, "?get=", paste(em(det_codes), collapse = ","), in_state))
  subj <- read_census_json(paste0(base, "/subject?get=", paste(em(subj_codes), collapse = ","), in_state))

  num <- function(x) {
    x <- suppressWarnings(as.numeric(x))
    x[x < 0] <- NA_real_          # negative "jam" values are codes, not data
    x
  }

  # Rename E/M columns to <name> and <name>_moe.
  tidy_em <- function(df, codes) {
    out <- data.frame(GEOID = paste0(df$state, df$county, df$tract))
    for (nm in names(codes)) {
      out[[nm]]                 <- num(df[[paste0(codes[[nm]], "E")]])
      out[[paste0(nm, "_moe")]] <- num(df[[paste0(codes[[nm]], "M")]])
    }
    out
  }

  moe <- dplyr::left_join(tidy_em(det, det_codes), tidy_em(subj, subj_codes), by = "GEOID") |>
    dplyr::mutate(county_geoid = substr(GEOID, 1, 5), .after = GEOID) |>
    dplyr::arrange(GEOID)

  if (anyDuplicated(moe$GEOID)) stop("MOE dataset has duplicated GEOIDs.", call. = FALSE)

  # An estimate without its MOE (or the reverse) would silently break Lab 3A.
  for (nm in c(names(det_codes), names(subj_codes))) {
    if (!identical(is.na(moe[[nm]]), is.na(moe[[paste0(nm, "_moe")]]))) {
      stop("Estimate/MOE missingness differs for ", nm,
           ". Inspect the raw values before shipping.", call. = FALSE)
    }
  }

  safe_dir_create(cfg$processed_dir)
  out_path <- file.path(cfg$processed_dir, sprintf("%s_tract_moe.csv", cfg$state_slug))
  readr::write_csv(moe, out_path)
  message("Wrote estimate + MOE dataset: ", out_path, " (", nrow(moe), " tracts)")

  attr(out_path, "acs_year") <- acs_year
  out_path
}


county_metro_build <- function(cfg) {
  if (!requireNamespace("readxl", quietly = TRUE)) {
    stop('Install readxl first: install.packages("readxl")', call. = FALSE)
  }
  message("Building county metro-status lookup (OMB ", CBSA_DELINEATION_YEAR, ") ...")

  safe_dir_create(cfg$build_dir)
  raw <- file.path(cfg$build_dir, basename(CBSA_DELINEATION_URL))
  if (!file.exists(raw)) {
    utils::download.file(CBSA_DELINEATION_URL, raw, mode = "wb", method = "libcurl", quiet = TRUE)
  }

  # Two title rows sit above the header; notes rows at the bottom have no FIPS.
  cbsa <- readxl::read_excel(raw, skip = 2, col_types = "text")
  needed <- c("FIPS State Code", "FIPS County Code", "CBSA Title",
              "Metropolitan/Micropolitan Statistical Area")
  if (length(setdiff(needed, names(cbsa))) > 0) {
    stop("Delineation file columns changed; inspect ", raw, call. = FALSE)
  }

  in_cbsa <- cbsa |>
    dplyr::filter(`FIPS State Code` == cfg$state_fips) |>
    dplyr::transmute(
      county_geoid = paste0(`FIPS State Code`, `FIPS County Code`),
      cbsa_title   = `CBSA Title`,
      metro_status = dplyr::recode(`Metropolitan/Micropolitan Statistical Area`,
                                   "Metropolitan Statistical Area" = "Metropolitan",
                                   "Micropolitan Statistical Area" = "Micropolitan")
    )

  # The delineation lists only counties IN a CBSA. Every other county in the
  # state is "Outside any CBSA"; the full county list comes from the Census API.
  counties <- read_census_json(sprintf(
    "https://api.census.gov/data/%d/acs/acs5?get=NAME&for=county:*&in=state:%s",
    cfg$acs_year, cfg$state_fips
  )) |>
    dplyr::transmute(county_geoid = paste0(state, county),
                     county_name  = sub(",.*$", "", NAME))

  lookup <- counties |>
    dplyr::left_join(in_cbsa, by = "county_geoid") |>
    dplyr::mutate(metro_status = dplyr::coalesce(metro_status, "Outside any CBSA")) |>
    dplyr::arrange(county_geoid)

  if (anyDuplicated(lookup$county_geoid)) stop("Duplicated counties in metro lookup.", call. = FALSE)
  if (nrow(in_cbsa) > 0 && !all(in_cbsa$county_geoid %in% lookup$county_geoid)) {
    stop("A delineation county is not in the Census county list.", call. = FALSE)
  }

  out_path <- file.path(cfg$processed_dir, sprintf("%s_county_metro.csv", cfg$state_slug))
  readr::write_csv(lookup, out_path)
  message("Wrote county metro lookup: ", out_path, " (", nrow(lookup), " counties)")
  out_path
}

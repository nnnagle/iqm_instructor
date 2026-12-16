# ==============================================================================
# CDC PLACES tract estimates (for Lab 3B).
#
# Downloads the PLACES census-tract data for the configured state from
# data.cdc.gov (Socrata API) and writes a long table: one row per tract x
# measure, with the estimate and the confidence limits CDC publishes with it
# (the dataset metadata does not state their level).
#
# PLACES estimates are MODEL-BASED (small-area estimation from BRFSS survey
# data, Census population and ACS data), not direct survey estimates. The 2024
# release uses BRFSS 2022 for 36 measures and BRFSS 2021 for 4 measures
# (dataset description on data.cdc.gov). Check data.cdc.gov for a newer release
# before a new academic year, and update PLACES_DATASET / PLACES_RELEASE.
#
# overlaps_input marks measures that re-measure an input of the rating (or a
# component of one), so they must NOT be used as the external outcome:
#   ACCESS2    lack of health insurance   ~ uninsured_pct
#   Disability category (all 7)            ~ disability_pct
#   LACKTRPT   transportation barriers    ~ novehicle_rate
#   FOODSTAMP  received food stamps       ~ poverty_rate
#
# Writes data/processed/<year>/<slug>_places_tract.csv and returns its path.
# ==============================================================================

PLACES_DATASET <- "ai6z-tcin"   # "PLACES: Local Data for Better Health, Census Tract Data 2024 release"
PLACES_RELEASE <- "2024"

PLACES_OVERLAP_IDS <- c("ACCESS2", "LACKTRPT", "FOODSTAMP")
PLACES_OVERLAP_CATEGORY <- "Disability"

places_build <- function(cfg) {
  message("Building CDC PLACES tract table (", PLACES_RELEASE, " release) ...")
  safe_dir_create(cfg$build_dir)

  raw <- file.path(cfg$build_dir, sprintf("places_%s_tract_%s.csv", PLACES_RELEASE, cfg$state_slug))
  if (!file.exists(raw)) {
    url <- sprintf(
      "https://data.cdc.gov/resource/%s.csv?stateabbr=%s&$limit=500000",
      PLACES_DATASET, cfg$state_abbr
    )
    utils::download.file(url, raw, mode = "wb", method = "libcurl", quiet = TRUE)
  }

  x <- readr::read_csv(raw, col_types = readr::cols(.default = "c"))
  needed <- c("locationname", "measureid", "measure", "category", "year",
              "data_value", "low_confidence_limit", "high_confidence_limit")
  if (length(setdiff(needed, names(x))) > 0) {
    stop("PLACES columns changed; inspect ", raw, call. = FALSE)
  }
  if (nrow(x) >= 500000) stop("PLACES download hit the row limit.", call. = FALSE)

  places <- x |>
    dplyr::transmute(
      GEOID        = locationname,
      measureid,
      measure,
      category,
      brfss_year   = as.integer(year),
      value        = as.numeric(data_value),
      ci_low       = as.numeric(low_confidence_limit),
      ci_high      = as.numeric(high_confidence_limit),
      overlaps_input = measureid %in% PLACES_OVERLAP_IDS |
                       category == PLACES_OVERLAP_CATEGORY
    ) |>
    dplyr::arrange(GEOID, measureid)

  if (anyDuplicated(places[c("GEOID", "measureid")])) {
    stop("Duplicated tract x measure rows in PLACES.", call. = FALSE)
  }
  if (any(nchar(places$GEOID) != 11)) stop("Unexpected PLACES tract IDs.", call. = FALSE)

  out_path <- file.path(cfg$processed_dir, sprintf("%s_places_tract.csv", cfg$state_slug))
  readr::write_csv(places, out_path)
  message("Wrote PLACES table: ", out_path, " (", dplyr::n_distinct(places$GEOID),
          " tracts, ", dplyr::n_distinct(places$measureid), " measures)")
  out_path
}

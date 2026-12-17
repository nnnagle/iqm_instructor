#!/usr/bin/env Rscript

# ==============================================================================
# GEOG 415 instructor build driver.
#
# Usage:
#   Rscript build.R                 # build all implemented labs
#   Rscript build.R lab1a           # build a single lab
#   Rscript build.R lab1a --overwrite   # replace an existing student package
#
# What it does:
#   1. Loads config.R and every helper in R/.
#   2. Ensures the canonical pinned data exist (builds them if missing).
#   3. Runs each requested lab's build.R, which assembles the student package
#      folder + zip under dist/<year>/.
#
# See README.md for the yearly-refresh checklist and API-key setup.
# ==============================================================================

source("config.R")
for (f in list.files("R", full.names = TRUE, pattern = "\\.R$")) source(f)
source("data/analytic.R")
source("data/hrsa.R")
source("data/analytic_moe.R")
source("data/places.R")

required_pkgs <- c("sf", "dplyr", "readr", "jsonlite")
missing_pkgs <- required_pkgs[!vapply(required_pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_pkgs) > 0) {
  stop("Install required packages first:\n  install.packages(c(",
       paste(sprintf('"%s"', missing_pkgs), collapse = ", "), "))",
       call. = FALSE)
}

message("GEOG 415 instructor build")
message("Academic year: ", config$academic_year)
message("State: ", config$state_name, " (FIPS ", config$state_fips, ")")


# ------------------------------------------------------------------------------
# Canonical data. Built once and shared by all labs. Delete data/processed/<year>
# to force a rebuild; otherwise existing files are reused.
# ------------------------------------------------------------------------------

build_canonical_data <- function(cfg) {
  source("data/acs.R", local = TRUE)
  source("data/tiger.R", local = TRUE)

  acs_path  <- file.path(cfg$processed_dir, sprintf("%s_acs_tract.csv", cfg$state_slug))
  gpkg_path <- file.path(cfg$processed_dir, sprintf("%s_tracts.gpkg", cfg$state_slug))

  # The RESOLVED vintages (after any auto-detection) are recorded next to the
  # processed data. This keeps them available when a later build reuses cached
  # files instead of re-downloading, so the student README/provenance never
  # falls back to NA.
  vintages_path <- file.path(cfg$processed_dir, "vintages.dcf")
  read_vintages <- function() {
    if (!file.exists(vintages_path)) return(NULL)
    v <- read.dcf(vintages_path)
    list(acs_year = as.integer(v[1, "acs_year"]),
         tiger_year = as.integer(v[1, "tiger_year"]))
  }
  write_vintages <- function(acs_year, tiger_year) {
    safe_dir_create(cfg$processed_dir)
    write.dcf(data.frame(acs_year = acs_year, tiger_year = tiger_year),
              vintages_path)
  }

  cached <- read_vintages()
  if (!is.null(cached)) {
    if (is.na(cfg$acs_year))   cfg$acs_year   <- cached$acs_year
    if (is.na(cfg$tiger_year)) cfg$tiger_year <- cached$tiger_year
  }

  if (!file.exists(acs_path)) {
    acs_path <- acs_build(cfg)
    cfg$acs_year <- attr(acs_path, "acs_year")   # pin resolved year for tiger
  } else {
    message("Reusing canonical ACS: ", acs_path)
  }

  resolved_tiger <- if (is.na(cfg$tiger_year)) cfg$acs_year else cfg$tiger_year
  if (!file.exists(gpkg_path)) {
    gpkg_path <- tiger_build(cfg, tiger_year = resolved_tiger)
    resolved_tiger <- attr(gpkg_path, "tiger_year")
  } else {
    message("Reusing canonical geography: ", gpkg_path)
  }
  cfg$tiger_year <- resolved_tiger

  write_vintages(cfg$acs_year, cfg$tiger_year)
  list(cfg = cfg, acs = acs_path, tracts = gpkg_path)
}

# ------------------------------------------------------------------------------
# Build requested labs.
# ------------------------------------------------------------------------------

args  <- commandArgs(trailingOnly = TRUE)
flags <- args[startsWith(args, "--")]
lab_args <- args[!startsWith(args, "--")]

# --overwrite replaces an existing student package instead of stopping.
if ("--overwrite" %in% flags) config$overwrite <- TRUE

unknown_flags <- setdiff(flags, "--overwrite")
if (length(unknown_flags) > 0) {
  stop("Unknown flag(s): ", paste(unknown_flags, collapse = " "),
       "\nUsage: Rscript build.R [lab1a lab1b ...] [--overwrite]", call. = FALSE)
}

implemented_labs  <- c("lab1a", "lab1b", "lab2a", "lab2b", "lab3a", "lab3b", "lab4a", "lab4b", "lab5a", "lab5b")
labs_needing_data <- c("lab1a")   # labs that draw on the canonical pinned data (ACS + tracts)
labs <- if (length(lab_args) > 0) lab_args else implemented_labs

# Build the canonical data only if a requested lab actually needs it, so
# `Rscript build.R lab1b` does not trigger an ACS/TIGER download or require a
# Census API key.
canonical <- NULL
if (any(labs %in% labs_needing_data)) {
  canonical <- build_canonical_data(config)
  config <- canonical$cfg
} else {
  message("No canonical (ACS/tracts) data needed for the requested labs.")
}

# Lab 2A ships an analysis-ready tract dataset and cleaned HRSA points (each
# built once, reused if already present).
analytic <- NULL
hrsa <- NULL
if ("lab2a" %in% labs) {
  analytic_path <- file.path(config$processed_dir,
                             sprintf("%s_tract_analysis.csv", config$state_slug))
  analytic <- if (file.exists(analytic_path)) {
    message("Reusing analysis-ready dataset: ", analytic_path); analytic_path
  } else {
    analytic_build(config)
  }

  hrsa_path <- file.path(config$processed_dir,
                         sprintf("%s_health_centers.gpkg", config$state_slug))
  hrsa <- if (file.exists(hrsa_path)) {
    message("Reusing HRSA points: ", hrsa_path); hrsa_path
  } else {
    hrsa_build(config)
  }
}

# Lab 3A ships the estimate + MOE dataset and the county metro lookup.
moe_data <- NULL
metro_data <- NULL
if ("lab3a" %in% labs) {
  moe_path <- file.path(config$processed_dir, sprintf("%s_tract_moe.csv", config$state_slug))
  moe_data <- if (file.exists(moe_path)) {
    message("Reusing MOE dataset: ", moe_path); moe_path
  } else {
    analytic_moe_build(config)
  }

  metro_path <- file.path(config$processed_dir, sprintf("%s_county_metro.csv", config$state_slug))
  metro_data <- if (file.exists(metro_path)) {
    message("Reusing county metro lookup: ", metro_path); metro_path
  } else {
    county_metro_build(config)
  }
}

# Lab 3B ships the CDC PLACES tract table.
places_data <- NULL
if ("lab3b" %in% labs) {
  places_path <- file.path(config$processed_dir, sprintf("%s_places_tract.csv", config$state_slug))
  places_data <- if (file.exists(places_path)) {
    message("Reusing PLACES tract table: ", places_path); places_path
  } else {
    places_build(config)
  }
}

for (lab in labs) {
  lab_build <- file.path("labs", lab, "build.R")
  if (!file.exists(lab_build)) {
    stop("No build.R for ", lab, " at ", lab_build, call. = FALSE)
  }
  message("\n---- building ", lab, " ----")
  # Each lab build sees: config, helpers, and `canonical` (paths to data).
  source(lab_build, local = TRUE)
}

message("\nBUILD COMPLETE. Student packages under: ", config$dist_dir)

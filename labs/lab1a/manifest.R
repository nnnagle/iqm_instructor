# ==============================================================================
# Lab 1A manifest — "R from zero: first script, first data, first map"
#
# Declares WHAT this lab distributes to students. The assembly logic lives in
# build.R; this file is the editable description of the package.
# ==============================================================================

manifest <- list(

  id           = "lab1a",
  title        = "GEOG 415 Lab 1A — R from zero",
  project_name = "GEOG415_Project",   # the cumulative project students keep all semester
  handout_stem = "lab1a_handout",

  # Lab 1A distributes a FULL project: students open this fresh in RStudio.
  # (Later labs distribute increments into the project students already have.)
  delivery = "project",

  # Standard student folder skeleton. This is the CANONICAL project structure,
  # identical for an individual project and the team project, so files copy
  # cleanly between them (see PROJECT_STRUCTURE.md).
  student_dirs = c(
    "data_raw",
    "data_processed",
    "figures",
    "metadata",
    "R",
    "tables",
    "report"
  ),

  # ACS columns Lab 1A ships. The canonical ACS carries the full candidate set;
  # Lab 1A deliberately starts with population + poverty only. GEOID is always
  # included as the key.
  acs_columns = c(
    "GEOID",
    "tract_name",
    "total_population",
    "total_population_moe",
    "poverty_universe",
    "poverty_universe_moe",
    "poverty_count",
    "poverty_count_moe"
  ),

  # Student-facing filenames for the two starter data files.
  acs_out_name   = "tn_acs_starter.csv",
  tracts_out_name = "tn_tracts.gpkg",

  # Files copied verbatim from templates/ into the project root.
  root_templates = c(
    "00_setup.R",
    "PROJECT_STRUCTURE.md",   # canonical layout + individual<->team mirror rules
    "CHANGELOG.md",           # one line per lab: what changed
    "_quarto.yml"             # reports run from the project root (same paths as scripts)
    # README.md is generated from templates/README.md with vintages filled in.
  ),

  # Handout source rendered into the package root at build time.
  handout_qmd = "handout/lab1a.qmd"
)

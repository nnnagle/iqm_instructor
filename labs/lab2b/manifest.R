# ==============================================================================
# Lab 2B manifest — "Construct and challenge Rating v0.1" (Module 2B)
#
# Lab 2B ships no data: teams build the rating from files they already have
# (data_raw/tn_tract_analysis.csv, tn_tracts.gpkg, tn_health_centers.gpkg) and
# from the indicators THEY kept in Lab 2A. The increment is a small, commented
# scoring function plus the two deliverable skeletons. Handout is a separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab2b",
  title        = "GEOG 415 Lab 2B — Construct and challenge Rating v0.1",

  handout_qmd  = "handout/lab2b.qmd",
  handout_stem = "lab2b_handout",

  # Files added to the student's existing project, keyed by their destination
  # path RELATIVE TO THE PROJECT ROOT (value = source under this lab folder).
  project_files = c(
    "R/score_tracts.R"                  = "templates/score_tracts.R",
    # Quarto project file (single source: the Lab 1A starter template). Shipped
    # here so projects started before it existed can render report/*.qmd.
    "_quarto.yml"                       = "../lab1a/templates/_quarto.yml",
    "metadata/scoring_specification.md" = "templates/scoring_specification.md",
    "report/rating_report.qmd"          = "templates/rating_report.qmd"
  )
)

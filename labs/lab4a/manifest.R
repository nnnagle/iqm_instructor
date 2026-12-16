# ==============================================================================
# Lab 4A manifest — "Fit and diagnose a simple linear model" (Module 4A)
#
# Lab 4A ships no data: students model their Lab 3B PLACES outcome
# (data_raw/tn_places_tract.csv, from the Lab 3B package) on their Rating v0.1
# score, and use the county metro lookup from Lab 3A. It ships the Module 4
# report template, which teams start now and finish in Lab 4B. Handout is a
# separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab4a",
  title        = "GEOG 415 Lab 4A — Fit and diagnose a simple linear model",

  handout_qmd  = "handout/lab4a.qmd",
  handout_stem = "lab4a_handout",

  # Files added to the student's existing project, keyed by destination path
  # relative to the project root (value = source under this lab folder).
  project_files = c(
    "report/model_report.qmd" = "templates/model_report.qmd"
  )
)

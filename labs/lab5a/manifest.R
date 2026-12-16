# ==============================================================================
# Lab 5A manifest — "Prediction, held-out evaluation, and geographic error"
# (Module 5A)
#
# Lab 5A ships no data. It ships the reference classification-metrics function
# (the truth for the lab's protocol-only AI exercise) and a short prediction
# report template, which the Module 5 package in Lab 5B draws on. Handout is a
# separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab5a",
  title        = "GEOG 415 Lab 5A — Prediction, held-out evaluation, and geographic error",

  handout_qmd  = "handout/lab5a.qmd",
  handout_stem = "lab5a_handout",

  # Files added to the student's existing project, keyed by destination path
  # relative to the project root (value = source under this lab folder).
  project_files = c(
    "R/prediction_tools.R"         = "templates/prediction_tools.R",
    "report/prediction_report.qmd" = "templates/prediction_report.qmd"
  )
)

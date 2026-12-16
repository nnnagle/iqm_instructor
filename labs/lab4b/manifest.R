# ==============================================================================
# Lab 4B manifest — "Build a modest multiple regression" (Module 4B)
#
# Lab 4B ships no data: the candidate predictors (share aged 65+, population
# density, county metro status) come from files students already have. It
# ships a commented Moran's I function and the model card template. Students
# finish the Module 4 report started in Lab 4A. Handout is a separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab4b",
  title        = "GEOG 415 Lab 4B — Build a modest multiple regression",

  handout_qmd  = "handout/lab4b.qmd",
  handout_stem = "lab4b_handout",

  # Files added to the student's existing project, keyed by destination path
  # relative to the project root (value = source under this lab folder).
  project_files = c(
    "R/spatial_tools.R"       = "templates/spatial_tools.R",
    "metadata/model_card.md"  = "templates/model_card.md"
  )
)

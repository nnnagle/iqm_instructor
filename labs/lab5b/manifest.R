# ==============================================================================
# Lab 5B manifest — "Freeze, document, and hand off the project" (Module 5B)
#
# Lab 5B ships no data. It ships the templates for the Module 5 package
# documents and a reference run-all script (the fallback for the run_all.R
# students write themselves). Handout is a separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab5b",
  title        = "GEOG 415 Lab 5B — Freeze, document, and hand off the project",

  handout_qmd  = "handout/lab5b.qmd",
  handout_stem = "lab5b_handout",

  # Files added to the student's existing project, keyed by destination path
  # relative to the project root (value = source under this lab folder).
  # None of these destinations exists in a student project before Lab 5B, so
  # the drag-in overwrites nothing (README_template.md is copied over
  # README.md by the students themselves).
  project_files = c(
    "R/run_all_reference.R"            = "templates/run_all_reference.R",
    "metadata/README_template.md"      = "templates/README_template.md",
    "metadata/source_inventory.md"     = "templates/source_inventory.md",
    "metadata/data_dictionary.md"      = "templates/data_dictionary.md",
    "metadata/model_card_prediction.md" = "templates/model_card_prediction.md",
    "metadata/reproduction_targets.md" = "templates/reproduction_targets.md",
    "HANDOFF_CHECKLIST.md"             = "templates/HANDOFF_CHECKLIST.md"
  )
)

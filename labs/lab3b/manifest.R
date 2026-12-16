# ==============================================================================
# Lab 3B manifest — "Compare the rating with external evidence" (Module 3B)
#
# Lab 3B ships one data file built instructor-side (data/places.R): CDC PLACES
# tract estimates for Tennessee, in long form, with a column marking the
# measures that re-measure a rating input. It also ships one commented function
# that repeats the lab's comparison for every eligible measure. Students finish
# the Module 3 brief they started in Lab 3A (no new template). Handout is a
# separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab3b",
  title        = "GEOG 415 Lab 3B — Compare the rating with external evidence",

  handout_qmd  = "handout/lab3b.qmd",
  handout_stem = "lab3b_handout",

  # Provided data, copied to this project-relative path. In data_raw/ because
  # to the student it is a given source they did not derive.
  places_dest = "data_raw/tn_places_tract.csv",

  # Files added to the student's existing project, keyed by destination path
  # relative to the project root (value = source under this lab folder).
  project_files = c(
    "R/evidence_tools.R" = "templates/evidence_tools.R"
  )
)

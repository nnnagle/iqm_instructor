# ==============================================================================
# Lab 3A manifest — "Audit the uncertainty in Rating v0.1" (Module 3A)
#
# Lab 3A ships two small data files built instructor-side (data/analytic_moe.R):
# the Lab 2A tract estimates paired with their ACS margins of error, and a
# county metro-status lookup. It also ships the commented uncertainty functions
# and the Module 3 brief template, which teams start now and finish in Lab 3B.
# Handout is a separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab3a",
  title        = "GEOG 415 Lab 3A — Audit the uncertainty in Rating v0.1",

  handout_qmd  = "handout/lab3a.qmd",
  handout_stem = "lab3a_handout",

  # Provided data, copied to these project-relative paths. In data_raw/ because
  # to the student they are given sources they did not derive.
  moe_dest   = "data_raw/tn_tract_moe.csv",
  metro_dest = "data_raw/tn_county_metro.csv",

  # Files added to the student's existing project, keyed by destination path
  # relative to the project root (value = source under this lab folder).
  project_files = c(
    "R/acs_uncertainty.R"                 = "templates/acs_uncertainty.R",
    # The Lab 3A AI prompt, as a file so students copy it exactly (a PDF
    # hyphenates and page-breaks it). Must match the prompt in the handout.
    "metadata/ai_prompt_lab3a.md"         = "templates/ai_prompt_lab3a.md",
    "report/uncertainty_evidence_brief.qmd" = "templates/uncertainty_evidence_brief.qmd"
  )
)

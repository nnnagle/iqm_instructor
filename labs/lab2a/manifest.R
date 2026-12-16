# ==============================================================================
# Lab 2A manifest — "Explore, compare, and choose indicators" (Module 2A)
#
# Lab 2A ships an increment into the existing GEOG415_Project: an analysis-ready
# tract dataset (so nobody is blocked by a rough Lab 1B) plus two deliverable
# skeletons. Handout is a separate PDF.
# ==============================================================================

manifest <- list(

  id           = "lab2a",
  title        = "GEOG 415 Lab 2A — Explore, compare, and choose indicators",

  handout_qmd  = "handout/lab2a.qmd",
  handout_stem = "lab2a_handout",

  # Provided analysis-ready dataset. Built instructor-side by data/analytic.R;
  # copied into the increment at this project-relative path. Shipped in data_raw/
  # because to the student it is a given source they did not derive.
  analytic_dest = "data_raw/tn_tract_analysis.csv",

  # Cleaned HRSA health-center points (data/hrsa.R). Students compute their own
  # accessibility measures from these.
  hrsa_dest = "data_raw/tn_health_centers.gpkg",

  # Deliverable skeletons, keyed by destination path relative to the project.
  project_files = c(
    "report/eda_brief.qmd"             = "templates/eda_brief.qmd",
    "metadata/indicator_decisions.md"  = "templates/indicator_decisions.md",
    # AI exercise: the reference ("truth") function students check their
    # AI-written county_rate() against, and the AI use log (prompt template
    # plus a worked example entry). The log is reused in later labs.
    "R/county_rate_reference.R"        = "templates/county_rate_reference.R",
    "metadata/ai_use_log.md"           = "templates/ai_use_log.md"
  )
)

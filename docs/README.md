# Planning documents

Living reference for instructors, TAs, and future agents. These describe the
*intent* of the course; they are **not** student-facing lab instructions.

- **`GEOG415_Lab_Sequence_Instructor_Semester_Map.md`** — session-by-session
  map: for each lab, what to assume students know, what the session must
  accomplish, and what should exist when they leave. One graded deliverable per
  module.
- **`geog415_semester_rating_project_plan.md`** — the design document: the
  cumulative Community Primary Care Priority Rating project, the six-module
  architecture, the twelve-lab sequence, data sources, and the constraints on
  what the course should *not* become.
- **`syllabus_outcomes.md`** — the course-content part of the syllabus
  (learning outcomes, module questions, take-homes, main material). Check labs
  against it.

These Markdown files were converted from the original Word documents; the
`.docx` remain the authored source of record. (The planning docs' lab numbers
have been rewritten to the 1A–6B scheme below.)

When these change, the build in this repo should follow them — not the reverse.

## Decisions that override the planning docs

Made by the instructor after the documents above were written; the build
follows these where the documents disagree.

- **Lab naming:** two labs per module, named 1A, 1B, 2A, 2B, … 6B (repo folders
  `labs/lab1a` … `labs/lab6b`).
- **One lab assignment per module**, turned in at the end of the B lab. A labs
  end with a checkpoint, not a submission.
- **Rating v0.1 is need-only** (Lab 2B). The project plan's
  "need + poor access" is not used: access measures are compared against the
  rating, not included in it.
- **Module 3 follows the project plan's split:** Lab 3A = ACS margins of error,
  uncertainty maps and rating stability (light simulation); Lab 3B = one
  external outcome (CDC PLACES) with effect size, interval, t-test, power and
  multiple comparisons. The semester map's 3A/3B wording differs.
- **Lab 3A uncertainty methods:**
  - Students compute the MOEs of the two derived rates (poverty, no-vehicle)
    with a *provided* function, `moe_proportion()`. It implements the Census
    proportion formula with the documented fallbacks: the ratio formula when
    the value under the root is negative, and MOE(num)/den when p = 1. Sources:
    Census Bureau, *Instructions for Applying Statistical Testing to ACS
    5-Year Data* (2018), and *ACS Accuracy of the Data: Worked Examples* (2019).
  - The rating-stability simulation is a provided, commented function,
    `simulate_rating()`. It uses Normal(estimate, SE) draws clamped to 0–1.
  - **Teams choose and justify their own CV cutoff.** No cutoff is presented as
    a Census standard.
  - The 90% / 10% "consistently in / out" stability lines are a course
    convention, stated as such.
- **Functions students use are provided** in a lab `R/` file (e.g.
  `score_tracts()`, `moe_proportion()`, `simulate_rating()`), never defined
  inline in a handout. Student-facing code stays simple: `mutate`, `summarise`,
  `ggplot` and the like.
- **Writing functions with AI is taught in three stages**, following the
  syllabus AI policy (use when assigned; disclose the tool, its use, and how the
  output was verified). Every stage pairs the AI-written function with a provided
  function that serves as the truth to test against and as a fallback. Every use
  is logged in `metadata/ai_use_log.md`, which ships in Lab 2A with the
  five-step protocol (specify, prompt, read, test, log) and a worked example
  entry.
  1. **Lab 2A** (the lightest lab that is not the R introduction): `county_rate()`.
     Students complete the OUTPUT, RULES and EXAMPLE parts of a prompt template
     and test against `county_rate_reference()`, using a made-up table that
     contains the awkward cases.
  2. **Lab 3A**: `my_moe_proportion()`. The full prompt is given; students
     test against `moe_proportion()` on four cases, one per rule.
  3. **A later lab** (Module 4 or later): students get only the protocol and
     write the whole prompt and their own test cases; a reference function is
     still provided.
- **One Module 3 brief** (`report/uncertainty_evidence_brief.qmd`) ships in
  Lab 3A, is finished in Lab 3B, and is turned in after 3B. Report templates
  teach by example: each contains worked sections written to the expected
  standard, with numbers computed from the team's own files, alongside the
  TODO sections.
- **Lab 3B external evidence:** CDC PLACES, 2024 release (data.cdc.gov dataset
  `ai6z-tcin`; BRFSS 2022, or 2021 for four measures). Teams choose one outcome
  from a short list (GHLTH, DIABETES, BPHIGH, COPD, CHECKUP) and record the
  expected direction before testing. Measures that re-measure a rating input
  (ACCESS2, LACKTRPT, FOODSTAMP and the Disability category) are flagged
  `overlaps_input` and never tested. Students run one Welch t-test by hand
  (difference first, then CI, then p), a power calculation, then
  `test_all_measures()` over the 30 eligible measures with a Bonferroni
  adjustment. The handout states that the PLACES model uses ACS poverty (so
  agreement is partly built in), quotes CDC's caution against program
  evaluation, and does not state a confidence level for PLACES's limits (the
  metadata gives none). No AI exercise in 3B.
- **Lab 4A simple regression:** the response is the team's Lab 3B PLACES
  outcome and the predictor is the Rating v0.1 score (a single component is
  left for 4B). Coefficient tables use `broom` (installed with the tidyverse);
  diagnostics use base R `plot(model)` saved with `png()`. The residual map is
  saved for Module 6. Moran's I, multiple regression, transformations and the
  model card are in 4B. The Module 4 report template
  (`report/model_report.qmd`) ships in 4A, with worked examples on a stroke
  model the template fits from the team's own rating.
- **Lab 4B multiple regression:** teams add one to three predictors from a fixed
  menu already in their files (share aged 65+, population density, county metro
  status), each tied to a missing process named in 4A. The one taught
  transformation is log10 of density (motivated by its skew). Moran's I uses a
  provided function, `moran_residuals()` (spdep, queen contiguity,
  row-standardized weights), which joins residuals to tracts by GEOID. The
  model card (`metadata/model_card.md`) follows the nine sections of Mitchell
  et al. (2019), "Model Cards for Model Reporting", adapted for a tract
  regression; its Factors are kinds of places, and Lab 4B computes unitary
  (by metro status, by priority) and intersectional (metro status x priority)
  residual summaries for it. Module 4 is turned in after 4B.
- **Modules 5 and 6 follow the semester map** (not the project plan): 5A =
  prediction with a held-out test set and geographic error (optional, scaffolded
  random forest); 5B = freeze and package the project (Module 5 assignment, the
  Reproducible Model Package); Module 6 = reproduction and fitness for use.
  **Module 6 is relatively short:** it adds a spatial regression (overriding the
  project plan's "do not require spatial regression"), and the rest of the time
  teams audit ("break") another team's package. **MAUP and scale are covered in
  lecture, not in a lab.**
- **Lab 5A prediction:** target = the highest-burden 20% of rated tracts on the
  team's outcome (direction from Lab 3B), matching the rating's top-20% line so
  the rating's priority flag is the no-model baseline. One 70/30 random split
  (seed 415); logistic regression with the Model 2 predictors; metrics are the
  four counts plus accuracy, sensitivity, specificity and precision, at 0.5 and
  at a "flag the top 20%" threshold; errors by metro status and on a map.
- **The protocol-only AI stage is in Lab 5A:** students write the whole prompt
  and their own tests for `my_classification_metrics()` (Entry 3 of the AI log),
  against the reference `classification_metrics()` in `R/prediction_tools.R`.
- **Lab 5B package:** package v1.0 = Rating v0.1 + Model 2 + logistic model v1;
  file names keep their `v01`/`v1` names (the version lives in the documents).
  Students write `run_all.R` themselves (four required jobs; building blocks in
  the handout; `R/run_all_reference.R` is the fallback). Each script is sourced
  with `local = new.env()`, so a script cannot use objects an earlier script
  made but did not save (helper functions sourced inside scripts still go to the
  global environment). The rebuild starts at the rating script, from
  `data_raw/`; the Lab 1A–2A scripts and the Census API download are not rerun.
  The handoff is a copy of the project with `data_processed/`, `figures/` and
  `tables/` emptied, plus `reference_outputs/` holding one figure and one
  result the team picks (documented in `metadata/reproduction_targets.md` so the
  receiving team can produce them by running the team's code, without writing
  any). The final source inventory and data dictionary move to `metadata/`; the
  prediction model gets its own Mitchell model card.

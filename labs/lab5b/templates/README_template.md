<!--
README TEMPLATE for the Module 5 package (Lab 5B).

Copy this whole file over your project's README.md, then fill in every ___ .
Carry over anything from your old README that is still true. Delete these
comment blocks when you are done.

Write for a stranger: an analyst who has R and RStudio, has never seen your
project, and cannot ask you anything.
-->

# Community Primary Care Priority Rating — Tennessee census tracts

**Team:** ___
**Package version:** v1.0 (Rating v0.1, Model 2, logistic prediction model v1)
**Frozen on:** ___

## Intended use

<!-- 3 to 5 sentences: what decision the rating could inform, for whom, at what
geographic level, and what kind of evidence it is (a comparison of tracts on
need, not a measure of access or of program effect). -->

___

**Out of scope.** Do not use this package to:

- Example (course-written): judge whether a clinic or program worked. The
  outcome data are model-based estimates, and CDC cautions against using them
  for program or policy evaluation.
- ___
- ___

## What is in this folder

| Folder or file | What it holds |
|----------------|---------------|
| `run_all.R` | Rebuilds every product below from `data_raw/`. |
| `04_rating.R` … `___` | The analysis scripts, in run order (table below). |
| `R/` | Helper functions the scripts load with `source()`. |
| `data_raw/` | Source data, exactly as received. Never edited. |
| `data_processed/`, `figures/`, `tables/` | Outputs. Empty in the handoff copy: `run_all.R` fills them. |
| `metadata/` | Source inventory, data dictionary, scoring specification, model cards, AI-use log, session info. |
| `report/` | Quarto reports (Modules 2–5). |
| `reference_outputs/` | Our copies of the reproduction targets (see `metadata/reproduction_targets.md`). |
| `CHANGELOG.md` | One entry per lab. |

## Requirements

- R ___ or later, and RStudio (any recent version).
- Packages: ___ <!-- every package any script loads with library(). Check
  metadata/session_info.txt after a rebuild for the versions you used. -->
- Install any missing package once, in the Console, e.g.
  `install.packages("spdep")`. The scripts do not install packages.
- No API key or internet connection is needed to rebuild.

## How to rebuild

1. Open `___.Rproj` in RStudio.
2. Restart R (Session → Restart R).
3. In the Console, run `source("run_all.R")`.
4. Expect it to take about ___ minutes. It ends with "Rebuild finished".

## Scripts, in run order

| Script | Reads | Writes |
|--------|-------|--------|
| `04_rating.R` | `data_raw/tn_tract_analysis.csv`, ___ | `data_processed/rating_v01.csv`, ___ |
| ___ | ___ | ___ |

**Not rerun by `run_all.R`:** ___ <!-- e.g. the Lab 1A–2A scripts and the Lab
1B download scripts. Say what each did and why it is not needed to rebuild
(e.g. the Census API download needs a personal key; the files it produced are
listed in metadata/source_inventory.md). -->

## Main outputs

| Output | What it is | Made by |
|--------|------------|---------|
| `data_processed/rating_v01.csv` | One row per tract: percentiles, score, rank, quintile, priority | `04_rating.R` |
| ___ | ___ | ___ |

## Documentation

- `metadata/source_inventory.md` — every data source.
- `metadata/data_dictionary.md` — every variable the package uses.
- `metadata/scoring_specification.md` — how the rating is computed.
- `metadata/model_card.md` — Model 2 (explanatory regression).
- `metadata/model_card_prediction.md` — the logistic prediction model.
- `metadata/reproduction_targets.md` — what a receiving team must reproduce.
- `metadata/ai_use_log.md` — where and how AI was used.

## Known issues

- ___ <!-- anything a user would trip over: a warning that is harmless, a
  script that is slow, a choice still in question. "None known" is an answer
  only if you tested. -->

## Contact

___

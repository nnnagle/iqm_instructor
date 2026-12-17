# Handoff checklist

<!--
Tick each item ([ ] becomes [x]) only after you have checked it in the
HANDOFF COPY, not in your working project. If an item does not apply, write
"n/a" and why. Leave this file in the package: the receiving team will read it.
-->

Team: ___ · Package version: v1.0 · Date: ___ · Checked by: ___

## Version

- [ ] The package version and freeze date are in `README.md` and `CHANGELOG.md`.
- [ ] No changes were made to the rating or models after the freeze, other than
      fixes recorded in `CHANGELOG.md`.

## Scripts

- [ ] Every script reads only relative paths (no `C:/...`, `/Users/...`, `setwd()`).
- [ ] No script installs packages or opens windows (`install.packages()`, `View()`).
- [ ] Every script loads the packages it uses and `source()`s the helpers it uses.
- [ ] `run_all.R` lists the scripts in the order in the README.

## Fresh rebuild

- [ ] In the handoff copy, `data_processed/`, `figures/` and `tables/` were
      emptied before the test.
- [ ] `source("run_all.R")` ran from a fresh session with no errors.
      Time taken: ___ minutes.
- [ ] Every output listed in the README was rebuilt.
- [ ] Both reproduction targets were rebuilt and match `reference_outputs/`.
- [ ] `report/prediction_report.qmd` renders.

## Documentation

- [ ] `README.md`: intended use, out-of-scope uses, requirements, how to rebuild,
      script order, outputs.
- [ ] `metadata/source_inventory.md`: every file in `data_raw/`.
- [ ] `metadata/data_dictionary.md`: every variable the package uses.
- [ ] `metadata/scoring_specification.md` matches the code.
- [ ] `metadata/model_card.md` and `metadata/model_card_prediction.md` complete.
- [ ] `metadata/reproduction_targets.md` complete.
- [ ] `metadata/session_info.txt` written by the rebuild.

## Safety and tidiness

- [ ] No API key appears in any file (search the folder for `key`).
- [ ] No `.RData` or `.Rhistory` file in the package.
- [ ] Generated outputs are not shipped: `data_processed/`, `figures/` and
      `tables/` are empty; only `reference_outputs/` holds copies.
- [ ] The zip file opens and contains one project folder.

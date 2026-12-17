# Reproduction targets

<!--
The team that receives your package in Lab 6A will try to reproduce ONE figure
and ONE statistical result, using only this package and these instructions. They
will not write any code: your scripts make the target, and your instructions
must be enough for them to run those scripts and find it.

Choose targets that matter: a figure and a number your conclusions rest on.

Fill in every ___ . Put your own copies of both targets in reference_outputs/.
Delete this comment when you are done.
-->

Team: ___ · Package version: v1.0 · Date: ___

## Target 1: a figure

- **Figure:** ___ <!-- what it shows, in one sentence -->
- **File it is saved to:** `figures/___.png`
- **Made by:** `___.R` (run by `run_all.R`)
- **Our copy:** `reference_outputs/___.png`
- **Steps to produce it:**
  1. Open `___.Rproj` in RStudio and restart R (Session → Restart R).
  2. In the Console, run `source("run_all.R")`. ___ <!-- anything else? -->
  3. Open `figures/___.png`.
- **What should match:** ___ <!-- e.g. the same tracts in the same classes;
  the same legend breaks; colors may render slightly differently. -->

## Target 2: a statistical result

- **Result:** ___ <!-- e.g. "the difference in mean DIABETES prevalence between
  priority and other tracts, with its 95% confidence interval" -->
- **Our value:** ___ <!-- the number(s), to the decimals you report -->
- **Saved in:** `tables/___.csv`, row ___, column ___
- **Made by:** `___.R` (run by `run_all.R`)
- **Our copy:** `reference_outputs/___.csv`
- **Steps to produce it:**
  1. Run `run_all.R` as for Target 1 (once is enough for both targets).
  2. ___ <!-- how to find the value: open the file, which row, which column -->
- **What counts as a match:** ___ <!-- e.g. "identical to 2 decimal places".
  Results that use a random seed should match exactly. -->

## If something does not match

___ <!-- What should the receiving team check first? (E.g. that they ran
run_all.R from a fresh session; the package versions in
metadata/session_info.txt.) -->

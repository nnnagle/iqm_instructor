# Data dictionary

<!--
The final version of the data dictionary you started in Lab 1B. One row for
EVERY variable the package's rating, models or reproduction targets use: inputs
from data_raw/ AND the variables your scripts create (percentiles, score,
priority, the outcome, the prediction target, density...). Fill in every ___ .
Delete this comment when you are done.

The test: could a stranger read one value in one file and know exactly what it
means, in what units, for whom, and where it came from?
-->

Team: ___ · Package version: v1.0 · Date: ___

## Inputs (from `data_raw/`)

| Variable | File | Definition (plain language) | Units | Denominator / universe | Source and vintage | Notes (uncertainty, missing values) |
|----------|------|-----------------------------|-------|------------------------|--------------------|-------------------------------------|
| `poverty_rate` | `tn_tract_analysis.csv` | Share of people whose income in the past 12 months was below the poverty level | proportion, 0 to 1 | `poverty_universe`: people for whom poverty status is determined (excludes, e.g., people in college dormitories) | ACS 5-year, ___ | Estimate with a margin of error (`tn_tract_moe.csv`); ___ tracts missing |
| ___ | ___ | ___ | ___ | ___ | ___ | ___ |

## Variables the scripts create

| Variable | File | Definition (plain language) | Units | How it is computed | Made by |
|----------|------|-----------------------------|-------|--------------------|---------|
| `score` | `data_processed/rating_v01.csv` | The priority rating: higher means higher need | 0 to 100 | Weighted mean of the input percentiles (see `metadata/scoring_specification.md`) | `04_rating.R` |
| ___ | ___ | ___ | ___ | ___ | ___ |

# Scoring specification — Rating v0.1

Community Primary Care Priority Rating, Tennessee census tracts.
Team: ___ · Version: v0.1 · Date: ___

Write this so that another team could rebuild **your exact rating** from this
document and `data_raw/` alone, without reading your code. Fill in every
`___`. Where a rule is a choice, say why you chose it.

## 1. What the rating is for

<!-- 2–3 sentences. What decision could Rating v0.1 inform, and for whom? It is a
NEED rating: access to existing health centers is deliberately not an input. -->

___

## 2. Data

- Source file: `data_raw/tn_tract_analysis.csv`
- ACS 5-year vintage: ___
- Unit: Tennessee census tracts (___ tracts in the file)

## 3. Inputs and directions

One row per indicator **in the baseline rating**. Direction: does a higher value
mean more need (+) or less need (−)? If any is (−), say how it was flipped.

| Indicator | What it measures (plain language) | Direction | Weight | Why it is in the rating |
|-----------|-----------------------------------|-----------|--------|-------------------------|
| ___ | ___ | + | 1 | ___ |
| ___ | ___ | + | 1 | ___ |
| ___ | ___ | + | 1 | ___ |

Indicators considered in Lab 2A but **not** included, and why (one line each,
pointing to `metadata/indicator_decisions.md`):

- ___

## 4. Standardization: percentiles

Each indicator is converted separately to a percentile among Tennessee tracts:
`100 * percent_rank(x)`, which runs from 0 (lowest value in the state) to 100
(highest). Tied values receive the same percentile. Tracts with a missing value
stay missing.

<!-- One sentence: what does a percentile keep, and what does it throw away? -->

___

## 5. Formula

Score for tract *i* = (sum over its non-missing indicators of weight × percentile)
÷ (sum of the weights of those indicators).

With equal weights, this is the plain average of the tract's percentiles.
Implemented in `R/score_tracts.R`, called from ___ (your script).

## 6. Missing-data rule

- Rule (`max_missing` = ___): ___
- Why this rule: ___
- Tracts not rated under this rule: ___ (they stay in the data as `NA`, shown
  grey on the map — never dropped silently).

## 7. Priority categories

- Quintiles of the score: 1 = lowest-scoring fifth of rated tracts, 5 = highest.
- **Priority flag:** a tract is a priority tract if it is in quintile 5 (the
  top 20% of rated tracts). Number of priority tracts: ___
- Rank: 1 = highest score in the state.

## 8. Intended interpretation

<!-- What does a score of, say, 80 mean in words? What does it NOT mean? (It is
relative to other Tennessee tracts, not an absolute amount of need.) -->

___

**Appropriate uses:** ___

**Inappropriate uses:** ___

## 9. Sensitivity: the one design choice tested

- Change tested (weight or inclusion): ___
- Why it is a reasonable alternative: ___
- Rank correlation (Spearman) between baseline and alternative scores: ___
- Tracts changing quintile: ___ of ___
- Tracts entering / leaving the top 20%: ___ / ___
- Table: `tables/weight_sensitivity.csv`
- What this means for who is prioritized: ___

## 10. Known limitations (carried into Module 3)

- ___ <!-- e.g. ACS estimates for small tracts are uncertain; the margins of
  error are not yet used — that is Module 3. -->
- ___

## 11. Outputs

- `data_processed/rating_v01.csv` — one row per tract: component percentiles
  (`*_pctl`), `n_used`, `score`, `rank`, `quintile`, `priority`.
- `figures/rating_map_v01.png`
- `tables/weight_sensitivity.csv`

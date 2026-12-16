# Model card — Model 2 (Module 4)

<!--
A model card is a short, plain-language record of what a model is for, what
goes into it, how well it works, and how it should and should NOT be used. Its
reader is someone who will see the model's results but not its code. Fill in
every ___ . Keep each answer to a few sentences. The report's numbers and this
card's numbers must agree: copy them from your saved tables.
-->

- **Team:** ___
- **Version and date:** Model 2, ___
- **Script that builds it:** ___ (saves `data_processed/model2.rds`)

## Purpose

- **Question the model answers:** ___
- **Intended users:** ___
- **Decision it is meant to inform:** ___

## Inputs and output

| Role | Variable | What it measures (units) | Source and years | Transformation |
|------|----------|--------------------------|------------------|----------------|
| Response | ___ | ___ | CDC PLACES 2024 release (BRFSS ___) | none |
| Predictor | Rating v0.1 score | ___ | ACS 2020–2024 | none |
| Predictor | ___ | ___ | ___ | ___ |
| Predictor | ___ | ___ | ___ | ___ |

- **Output:** ___ <!-- What does the model produce: coefficients, fitted values,
  residuals? In what units? -->
- **Tracts included / excluded:** ___

## Performance

- **R² (Model 1 → Model 2):** ___
- **Typical error (sigma):** ___
- **Moran's I of the residuals (Model 1 → Model 2):** ___
- **Where it fits worst:** ___ <!-- name places -->

## Assumptions and how well they hold

| Assumption | Holds? | Evidence | Consequence if it does not |
|------------|--------|----------|----------------------------|
| Linearity | ___ | ___ | ___ |
| Constant variance | ___ | ___ | ___ |
| Normal residuals | ___ | ___ | ___ |
| Independent residuals | ___ | ___ | ___ |

## Appropriate uses

- ___

## Inappropriate uses

- Example (course-written): treating a coefficient as the effect of changing a
  tract's circumstances. The model compares tracts; it does not say what would
  happen if a tract changed.
- ___
- ___

## Ethical considerations

- ___ <!-- Who could be helped or harmed if this model's results were used to
  direct resources? Whose situation does it describe worst? -->

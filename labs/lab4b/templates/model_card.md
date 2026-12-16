# Model card — Model 2 (Module 4)

<!--
A model card is a short, plain-language record of a model for people who will
use its results without reading its code. The nine sections and their prompts
follow Mitchell et al., "Model Cards for Model Reporting" (FAT* 2019), adapted
here for a regression on census tracts. Their paper was written for
machine-learning models that classify people; where a prompt fits a tract model
differently, the note under it says how.

Fill in every ___ , for MODEL 2. Keep each answer to a few sentences. Numbers
must match your saved tables (tables/model_comparison.csv,
tables/model2_coefficients.csv) and the disaggregated results you compute in
Lab 4B.
-->

## 1. Model Details

- **Person or organization developing the model:** ___ (team members)
- **Model date:** ___
- **Model version:** Model 2 (Model 1 is the simple regression from Lab 4A)
- **Model type:** linear regression fitted by least squares (`lm()` in R)
- **Information about the fitting method, parameters and features:** ___
  <!-- The response, each predictor (with units), and any transformation
  (e.g. log10 of density). -->
- **Paper or other resource for more information:** `report/model_report.qmd`
- **Citation details:** ___ <!-- how someone should cite this model -->
- **License:** ___ <!-- e.g. "course project; not licensed for reuse" -->
- **Where to send questions or comments about the model:** ___

## 2. Intended Use

- **Primary intended uses:** ___
- **Primary intended users:** ___ <!-- specific: who, deciding what? -->
- **Out-of-scope use cases:**
  - Example (course-written): treating a coefficient as the effect of changing a
    tract's circumstances. The model compares tracts; it does not say what
    would happen if a tract changed.
  - ___
  - ___

## 3. Factors

<!-- In Mitchell et al., factors are the groups, instruments and environments
across which a model's performance may vary. For a model of census tracts, the
"groups" are KINDS OF PLACES: urban or rural, metropolitan status, city or
county, size of population, and so on. -->

- **Relevant factors:** ___ <!-- Across which kinds of places might this model
  work better or worse? How did you decide (e.g. from your Lab 4A residual
  map)? -->
- **Evaluation factors:** ___ <!-- Which factors do you report results for in
  section 7, and why? If some relevant factors are not reported, why not
  (e.g. no data)? -->

## 4. Metrics

- **Model performance measures:** ___ <!-- Which do you report (R², adjusted
  R², sigma, mean residual, Moran's I of the residuals), and why these? -->
- **Decision thresholds:** ___ <!-- Does the model itself use a cutoff? (It
  produces continuous values. The rating's top-20% line is not part of this
  model.) Say so. -->
- **Approaches to uncertainty and variability:** ___ <!-- How were the
  coefficients' confidence intervals computed, what do they assume, and does
  that assumption hold (Moran's I)? -->

## 5. Evaluation Data

- **Datasets:** ___ <!-- every source, with years: PLACES release and BRFSS
  year, ACS years, tract boundaries, OMB delineation -->
- **Motivation:** ___ <!-- why these data -->
- **Preprocessing:** ___ <!-- joins, tracts excluded and why, transformations -->

## 6. Training Data

<!-- The data the model was fitted to. Mitchell et al. ask that, where possible,
this section mirror Evaluation Data. -->

___ <!-- State whether the model was fitted to the same tracts it is evaluated
on. (It was: this course separates fitting data from test data in Module 5.)
Say what that means for how much to trust the performance measures. -->

## 7. Quantitative Analyses

<!-- Results broken down by the evaluation factors in section 3, with
uncertainty where you can give it. -->

- **Overall results (Model 1 → Model 2):** ___ <!-- R², adjusted R², sigma,
  Moran's I -->
- **Unitary results:** ___ <!-- performance for each factor on its own: e.g.
  mean residual and typical error (RMSE) by metro status -->
- **Intersectional results:** ___ <!-- performance for combinations of factors:
  e.g. metro status AND priority vs. other tracts -->

## 8. Ethical Considerations

<!-- Mitchell et al. suggest these questions. Answer each in a sentence or two. -->

- **Data:** ___ <!-- Does the model use sensitive data? About whom? -->
- **Human life:** ___ <!-- Is it meant to inform decisions about health or
  safety, or could it be used that way? -->
- **Mitigations:** ___ <!-- What did you do to reduce the risk of misuse? -->
- **Risks and harms:** ___ <!-- Who could be harmed if resources followed this
  model? How likely, how serious? If unknown, say so. -->
- **Use cases:** ___ <!-- Any uses that are especially fraught? -->

## 9. Caveats and Recommendations

- **Assumptions and how well they hold:** ___ <!-- linearity, constant
  variance, normal residuals, independent residuals: one line each, with your
  evidence -->
- **Further testing the results suggest:** ___
- **Places or groups not well represented in the data:** ___
- **Recommendations for anyone using the model:** ___

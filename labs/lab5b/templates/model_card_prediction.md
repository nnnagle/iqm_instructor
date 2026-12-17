# Model card — logistic prediction model v1 (Module 5)

<!--
A second model card, for the prediction model you fitted in Lab 5A. The nine
sections follow Mitchell et al., "Model Cards for Model Reporting" (FAT* 2019),
as in your Model 2 card (metadata/model_card.md). This card is shorter: where an
answer is the same as in the Model 2 card, say "As in the Model 2 card" and
add only what differs.

Unlike Model 2, this model makes a yes/no call with a threshold, and it was
evaluated on test tracts it was not fitted to. Those are the sections that
matter most here.

Fill in every ___ . Numbers must match tables/performance_test.csv and the
results by metro status you computed in Lab 5A. Delete these comments when you
are done.
-->

## 1. Model Details

- **Person or organization developing the model:** ___
- **Model date:** ___
- **Model version:** logistic prediction model v1 (`data_processed/logit_v1.rds`)
- **Model type:** logistic regression (`glm(..., family = binomial)` in R)
- **Information about the fitting method, parameters and features:** ___
  <!-- The target (outcome, direction, cutoff value), each predictor, and the
  training/test split (proportion and seed). -->
- **Paper or other resource for more information:** `report/prediction_report.qmd`
- **Citation details, license, where to send questions:** As in the Model 2 card.

## 2. Intended Use

- **Primary intended uses:** ___ <!-- e.g. screening tracts for a closer look:
  for what decision? -->
- **Primary intended users:** ___
- **Out-of-scope use cases:**
  - Example (course-written): reading an odds ratio as the effect of changing a
    predictor. The model was chosen for prediction, not explanation.
  - ___

## 3. Factors

- **Relevant factors:** ___ <!-- kinds of places where the model may make
  more or different errors -->
- **Evaluation factors:** ___ <!-- the factors you report in section 7 (at
  least metro status) -->

## 4. Metrics

- **Model performance measures:** ___ <!-- which of accuracy, sensitivity,
  specificity and precision you report, why, and the "no tract is high-burden"
  baseline -->
- **Decision thresholds:** ___ <!-- the threshold you chose (0.5 or top 20%)
  and why, in terms of who bears false positives and false negatives -->
- **Approaches to uncertainty and variability:** ___ <!-- one random split of
  about ___ test tracts: what does that mean for how far to trust a difference
  of a few tracts? -->

## 5. Evaluation Data

- **Datasets:** the test tracts: ___ tracts (___% of rated tracts), of which ___
  are high-burden.
- **Motivation:** ___ <!-- why hold tracts out at all -->
- **Preprocessing:** ___ <!-- how the split was made; tracts excluded and why -->

## 6. Training Data

___ <!-- the training tracts: how many, share high-burden. Say plainly that the
model never saw the test tracts. -->

## 7. Quantitative Analyses

- **Overall results (test set):** ___ <!-- the performance table in words:
  tracts found, tracts flagged wrongly, compared with the rating's own priority
  list. Check that both flagged about the same number of tracts. -->
- **Unitary results:** ___ <!-- by metro status: how many high-burden tracts
  the model found in each kind of place -->
- **Intersectional results:** ___ <!-- a combination, if your counts allow it
  (e.g. metro status AND priority). If the cells are too small to say anything,
  say so and give the counts. -->

## 8. Ethical Considerations

- **Data, human life, mitigations, use cases:** As in the Model 2 card, plus:
  ___
- **Risks and harms:** ___ <!-- who is hurt by this model's false negatives?
  Where do they fall (section 7)? -->

## 9. Caveats and Recommendations

- **Caveats:** ___ <!-- e.g. one split; the target is itself a model-based
  estimate; the predicted-probability map includes tracts used to fit the model -->
- **Recommendations for anyone using the model:** ___

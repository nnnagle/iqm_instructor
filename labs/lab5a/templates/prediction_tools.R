# ==============================================================================
# Prediction tools for Module 5 (Lab 5A).
#
#   classification_metrics()   compare yes/no predictions with what happened
#
# This is the REFERENCE function for the Lab 5A AI exercise: you write your own
# version, my_classification_metrics(), with AI, and test it against this one.
# If yours cannot be made to work, use this one and say so in your AI log.
# ==============================================================================

library(dplyr)


# ------------------------------------------------------------------------------
# classification_metrics(): how well do predicted probabilities, turned into
# yes/no predictions at a threshold, match the observed yes/no outcome?
#
# Arguments
#   observed    TRUE/FALSE: did the tract turn out to be high-burden?
#   prob        predicted probabilities, 0 to 1, in the same order
#   threshold   a tract is PREDICTED high-burden if prob >= threshold
#
# Rules
#   - A pair where observed or prob is missing (NA) is left out.
#   - A rate whose denominator is 0 is NA (not NaN): e.g. precision when no
#     tract is predicted high-burden.
#
# Returns one row:
#   n            pairs used
#   tp, fp       true positives (predicted yes, was yes); false positives
#                (predicted yes, was no)
#   fn, tn       false negatives (predicted no, was yes); true negatives
#   accuracy     (tp + tn) / n          share of all predictions that are right
#   sensitivity  tp / (tp + fn)         share of the real high-burden tracts found
#   specificity  tn / (tn + fp)         share of the other tracts correctly left out
#   precision    tp / (tp + fp)         share of the flagged tracts that really
#                                       are high-burden
# ------------------------------------------------------------------------------
classification_metrics <- function(observed, prob, threshold = 0.5) {
  keep      <- !is.na(observed) & !is.na(prob)
  observed  <- observed[keep]
  predicted <- prob[keep] >= threshold

  tp <- sum(predicted & observed)
  fp <- sum(predicted & !observed)
  fn <- sum(!predicted & observed)
  tn <- sum(!predicted & !observed)

  rate <- function(num, den) if (den > 0) num / den else NA_real_

  tibble(
    n           = length(observed),
    tp = tp, fp = fp, fn = fn, tn = tn,
    accuracy    = rate(tp + tn, tp + fp + fn + tn),
    sensitivity = rate(tp, tp + fn),
    specificity = rate(tn, tn + fp),
    precision   = rate(tp, tp + fp)
  )
}

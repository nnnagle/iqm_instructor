# ==============================================================================
# Uncertainty tools for Module 3 (Lab 3A).
#
#   moe_proportion()   the margin of error of a rate you computed yourself
#   simulate_rating()  how stable is each tract's rating, given the MOEs?
#
# Read both with your team before you use them. Like score_tracts(), they are
# short on purpose: every line is something you should be able to explain.
# ==============================================================================

library(dplyr)


# ------------------------------------------------------------------------------
# moe_proportion(): MOE of a proportion p = num / den, where the numerator is a
# SUBSET of the denominator (people below poverty are some of the people whose
# poverty status is known; households with no vehicle are some of all
# households).
#
# This is the Census Bureau's approximation (ACS "Instructions for Applying
# Statistical Testing", 2018; "ACS Accuracy of the Data: Worked Examples", 2019):
#
#   MOE(p) = sqrt( MOE(num)^2 - p^2 * MOE(den)^2 ) / den
#
# The Census documents say you can use MOEs directly in place of standard errors
# in this formula, so no conversion is needed here. The result is a 90% MOE, in
# the same units as p (a proportion, 0 to 1).
#
# Two special cases, also from the Census instructions:
#   * If the value under the square root is negative, use the RATIO formula
#     instead: the same thing with a PLUS sign.
#   * If p = 1, use MOE(num) / den.
# If den is 0 the rate is undefined, so its MOE is NA.
#
# Like the other Census formulas for derived estimates, this ignores the
# correlation between numerator and denominator, so it is an approximation.
# ------------------------------------------------------------------------------
moe_proportion <- function(num, num_moe, den, den_moe) {
  p <- num / den
  under_root <- num_moe^2 - p^2 * den_moe^2
  ratio_root <- num_moe^2 + p^2 * den_moe^2   # the fallback (plus sign)

  moe <- if_else(under_root < 0, sqrt(ratio_root), sqrt(under_root)) / den
  moe <- if_else(!is.na(p) & p == 1, num_moe / den, moe)
  if_else(den > 0, moe, NA_real_)
}


# ------------------------------------------------------------------------------
# simulate_rating(): re-score every tract many times, each time with inputs
# that differ from the published estimates by amounts consistent with their
# margins of error. Tracts whose priority status keeps flipping between draws
# are UNSTABLE: the data cannot tell us reliably which side of the line they
# are on.
#
# Arguments
#   inputs       one row per tract: GEOID, then for each indicator in `weights`
#                a column <indicator> (the estimate) and <indicator>_se (its
#                standard error). Put EVERY indicator on the 0-1 proportion
#                scale first (see the handout); draws are kept inside 0-1.
#   weights      the same named weight vector you gave score_tracts().
#   max_missing  the same missing-data rule you used for Rating v0.1.
#   n_draws      how many simulated versions of the data to score.
#   seed         fixes the random numbers so your results are reproducible.
#
# Returns one row per tract:
#   share_priority  share of draws in which the tract was in the top 20%
#   rank_median     its median rank across draws (1 = highest priority)
#   rank_lo, rank_hi the 5th and 95th percentiles of its rank across draws:
#                   the middle 90% of the ranks it received
#
# Assumptions you must state when you report results:
#   * each estimate's error follows a Normal distribution with SD = its
#     standard error (the same assumption behind the 90% MOE = 1.645 x SE);
#   * errors are independent across indicators and across tracts (the Census
#     formulas for derived estimates likewise leave out covariance);
#   * draws below 0 or above 1 are set to 0 or 1, since a rate cannot leave
#     that range. For estimates near 0 this pushes draws upward a little.
#   * which tracts are missing is fixed; only the values vary.
# ------------------------------------------------------------------------------
simulate_rating <- function(inputs, weights, max_missing = 0,
                            n_draws = 500, seed = 415) {
  ind <- names(weights)
  stopifnot(all(ind %in% names(inputs)),
            all(paste0(ind, "_se") %in% names(inputs)))

  # A tract with an estimate but no standard error cannot be simulated.
  for (v in ind) {
    if (any(!is.na(inputs[[v]]) & is.na(inputs[[paste0(v, "_se")]]))) {
      stop("Some tracts have an estimate of ", v, " but no standard error.")
    }
  }

  set.seed(seed)
  n <- nrow(inputs)
  priority <- matrix(NA, n, n_draws)   # one row per tract, one column per draw
  rank     <- matrix(NA, n, n_draws)

  for (k in seq_len(n_draws)) {
    draw <- select(inputs, GEOID)

    for (v in ind) {
      # One random value per tract: estimate + Normal noise with SD = its SE,
      # kept inside the 0-1 range.
      # (A missing estimate stays missing; its missing SE is treated as 0 so
      # rnorm() does not warn.)
      x <- inputs[[v]] + rnorm(n, mean = 0, sd = coalesce(inputs[[paste0(v, "_se")]], 0))
      draw[[v]] <- 100 * percent_rank(pmin(pmax(x, 0), 1))   # to percentiles, as in Lab 2B
    }

    # Score this version of the data exactly the way Rating v0.1 was scored.
    s <- score_tracts(draw, weights, max_missing = max_missing)
    s <- s[match(inputs$GEOID, s$GEOID), ]   # keep tracts in the same order
    priority[, k] <- s$priority
    rank[, k]     <- s$rank
  }

  tibble(
    GEOID          = inputs$GEOID,
    share_priority = rowMeans(priority),
    rank_median    = apply(rank, 1, median),
    rank_lo        = apply(rank, 1, quantile, probs = 0.05, na.rm = TRUE, names = FALSE),
    rank_hi        = apply(rank, 1, quantile, probs = 0.95, na.rm = TRUE, names = FALSE)
  )   # unrated tracts are NA in every draw, so all four columns are NA for them
}

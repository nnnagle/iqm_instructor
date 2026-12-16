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

  under_root <- if_else(under_root < 0, ratio_root, under_root)   # Census fallback
  moe <- sqrt(under_root) / den
  moe <- if_else(!is.na(p) & p == 1, num_moe / den, moe)          # the p = 1 rule
  if_else(den > 0, moe, NA_real_)                                 # no rate, no MOE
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
#                Every tract with an estimate must have a standard error.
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
  set.seed(seed)      # the same random numbers every run, so results reproduce
  results <- list()   # will hold one small table per draw

  for (k in 1:n_draws) {
    draw <- select(inputs, GEOID)

    # Make one noisy version of each indicator.
    for (v in names(weights)) {
      est <- inputs[[v]]                      # the published estimates
      se  <- inputs[[paste0(v, "_se")]]       # their standard errors
      se  <- coalesce(se, 0)                  # missing estimate: no SE; 0 avoids a warning
      x   <- est + rnorm(length(est), mean = 0, sd = se)   # estimate + random noise
      x   <- pmin(pmax(x, 0), 1)              # keep every value between 0 and 1
      draw[[v]] <- 100 * percent_rank(x)      # to percentiles, as in Lab 2B
    }

    # Score this version of the data exactly the way Rating v0.1 was scored,
    # and keep each tract's rank and priority flag.
    s <- score_tracts(draw, weights, max_missing = max_missing)
    results[[k]] <- select(s, GEOID, rank, priority)
  }

  # Stack the draws (one row per tract per draw) and summarise each tract.
  # Unrated tracts are NA in every draw, so their summaries are NA too.
  bind_rows(results) |>
    group_by(GEOID) |>
    summarise(share_priority = mean(priority),
              rank_median    = median(rank),
              rank_lo        = quantile(rank, 0.05, na.rm = TRUE),
              rank_hi        = quantile(rank, 0.95, na.rm = TRUE))
}

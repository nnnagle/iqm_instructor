# ==============================================================================
# score_tracts() — turn component percentiles into a weighted priority score.
#
# Lab 2B walks through this function line by line. You should be able to explain
# every line before you use it: a rating you can't explain is not one you can
# defend.
#
# Inputs
#   pct_table       One row per tract: GEOID plus one column per indicator,
#                   already converted to a 0-100 percentile (see the handout).
#   weights         A NAMED numeric vector. The names choose which indicators
#                   go into the score; the values are their weights.
#                   Equal weights:  c(poverty_rate = 1, uninsured_pct = 1)
#                   Double one:     c(poverty_rate = 1, uninsured_pct = 2)
#   max_missing     Your MISSING-DATA RULE: how many of the indicators a tract
#                   may be missing and still receive a score. The default, 0,
#                   means "any missing input -> not rated". 1 means "average
#                   whatever the tract has, if it is missing at most one". Because
#                   it counts what is MISSING, the same rule still means the same
#                   thing when you add or drop an indicator.
#
# Output: one row per tract with
#   n_used    how many indicators the tract actually had
#   score     weighted average of its percentiles (0-100); NA = not rated
#   rank      1 = highest score in the state
#   quintile  1 (lowest-scoring fifth) ... 5 (highest-scoring fifth)
#   priority  TRUE for the top quintile: the "top 20%" priority flag
# ==============================================================================

score_tracts <- function(pct_table, weights, max_missing = 0) {

  stopifnot(
    !is.null(names(weights)),          # weights must be named by indicator
    all(names(weights) %in% names(pct_table)),
    all(weights > 0),
    max_missing >= 0, max_missing < length(weights)
  )

  pct_table |>
    # Keep only the indicators this rating uses.
    select(GEOID, all_of(names(weights))) |>
    # Long format: one row per tract x indicator, so every indicator is handled
    # by the same arithmetic.
    pivot_longer(-GEOID, names_to = "indicator", values_to = "percentile") |>
    # Look up each row's weight by its indicator name.
    mutate(weight = weights[indicator]) |>
    group_by(GEOID) |>
    summarise(
      n_used = sum(!is.na(percentile)),
      # Weighted average over the indicators the tract HAS: sum(weight x
      # percentile) divided by the sum of the weights actually used.
      score  = sum(weight * percentile, na.rm = TRUE) /
               sum(weight[!is.na(percentile)]),
      .groups = "drop"
    ) |>
    mutate(
      # Apply the missing-data rule: too few inputs -> not rated (NA).
      score    = if_else(length(weights) - n_used <= max_missing, score, NA_real_),
      rank     = min_rank(desc(score)),   # 1 = highest priority
      quintile = ntile(score, 5),         # 5 = highest-scoring fifth
      priority = quintile == 5            # top-20% flag
    )
}

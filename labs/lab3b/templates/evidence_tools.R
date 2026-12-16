# ==============================================================================
# Evidence tools for Module 3 (Lab 3B).
#
#   test_all_measures()   the same priority-vs-other comparison, run for every
#                         eligible PLACES measure at once
#
# Read it with your team before you use it. It does nothing you have not
# already done by hand for your own outcome: it just repeats it.
# ==============================================================================

library(dplyr)


# ------------------------------------------------------------------------------
# test_all_measures(): for each PLACES measure that does NOT re-measure a rating
# input, compare the mean in priority tracts with the mean in all other rated
# tracts, using the same Welch t-test you ran for your own outcome.
#
# Arguments
#   places   the PLACES table (data_raw/tn_places_tract.csv)
#   rating   your Rating v0.1 (data_processed/rating_v01.csv), with GEOID and
#            the TRUE/FALSE column `priority`
#
# Returns one row per measure, smallest p-value first:
#   mean_priority, mean_other   mean prevalence (%) in each group
#   difference                  mean_priority - mean_other (percentage points)
#   ci_low, ci_high             95% confidence interval for the difference
#   p_value                     from the t-test
# ------------------------------------------------------------------------------
test_all_measures <- function(places, rating) {
  d <- places |>
    filter(!overlaps_input) |>                           # never test an input
    inner_join(select(rating, GEOID, priority), by = "GEOID") |>
    filter(!is.na(priority), !is.na(value))              # rated tracts only

  results <- list()   # will hold one row per measure

  for (m in unique(d$measureid)) {
    one   <- filter(d, measureid == m)
    pri   <- one |> filter(priority) |> pull(value)
    other <- one |> filter(!priority) |> pull(value)
    tt    <- t.test(pri, other)                          # Welch t-test, as by hand

    results[[m]] <- tibble(
      measureid     = m,
      measure       = one$measure[1],
      mean_priority = mean(pri),
      mean_other    = mean(other),
      difference    = mean(pri) - mean(other),
      ci_low        = tt$conf.int[1],
      ci_high       = tt$conf.int[2],
      p_value       = tt$p.value
    )
  }

  bind_rows(results) |> arrange(p_value)
}

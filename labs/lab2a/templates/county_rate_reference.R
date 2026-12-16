# ==============================================================================
# county_rate_reference(): the course's REFERENCE answer for the Lab 2A
# AI exercise. Use it to CHECK the county_rate() function you write with AI:
# for the same inputs, the two must give the same result.
#
# Do not copy this into your own function: the point of the exercise is to
# write a precise specification, get code from it, and verify that code.
#
# What it does: aggregates a tract-level count and its universe (denominator)
# to counties THE RIGHT WAY (sum the counts, sum the universes, then divide),
# not by averaging the tract rates.
#
# Arguments
#   data          one row per tract, with a text column county_geoid
#   count_col     the NAME of the count column, as text, e.g. "poverty_count"
#   universe_col  the NAME of its universe column, e.g. "poverty_universe"
#
# Returns one row per county, sorted by county_geoid, with columns
#   county_geoid, count, universe, rate
#
# Rules
#   * A tract missing the count OR the universe is left out of BOTH sums
#     (otherwise its people would be counted in the denominator only).
#   * A county whose universe sums to 0 gets rate NA (not NaN).
#   * A county with no usable tracts at all does not appear.
# ==============================================================================

library(dplyr)

county_rate_reference <- function(data, count_col, universe_col) {
  data |>
    # keep only the three columns we need, renamed to simple names
    select(county_geoid, count = all_of(count_col), universe = all_of(universe_col)) |>
    # a tract missing either number cannot be used in either sum
    filter(!is.na(count), !is.na(universe)) |>
    # add up each county's tracts
    group_by(county_geoid) |>
    summarise(count = sum(count), universe = sum(universe)) |>
    # divide; a zero universe has no rate
    mutate(rate = if_else(universe > 0, count / universe, NA_real_)) |>
    arrange(county_geoid)
}

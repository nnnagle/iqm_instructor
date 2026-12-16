# ==============================================================================
# Spatial tools for Module 4 (Lab 4B).
#
#   moran_residuals()   Moran's I for a model's residuals: do neighboring
#                       tracts have similar residuals?
#
# Needs the spdep package, once:  install.packages("spdep")
# Read it with your team before you use it.
# ==============================================================================

library(dplyr)
library(sf)
library(spdep)


# ------------------------------------------------------------------------------
# moran_residuals(): Moran's I of the residuals of one model.
#
# Arguments
#   res      a table with one row per tract in the model: a GEOID column and a
#            residual column (e.g. the output of augment())
#   tracts   the tract boundaries (data_raw/tn_tracts.gpkg, read with st_read())
#   resid    the name of the residual column; ".resid" by default
#
# What it does
#   1. Joins the residuals to the tract shapes BY GEOID, so every residual is
#      matched to its own tract. (Never pair residuals with shapes by row
#      order: the two tables are rarely in the same order, and the answer would
#      be meaningless.)
#   2. Finds each tract's NEIGHBORS: the tracts that share a border or a corner
#      with it ("queen" contiguity, as in chess). Only tracts in the model count.
#   3. Compares each tract's residual with the AVERAGE residual of its
#      neighbors ("row-standardized" weights: each tract's neighbors share a
#      total weight of 1), and summarizes that over all tracts as Moran's I.
#
# Returns one row:
#   moran_i     Moran's I. Near 0: residuals are scattered like salt and pepper.
#               Positive: neighbors have similar residuals (clustering).
#               Negative: neighbors tend to have opposite residuals.
#   expected    the value Moran's I would have, on average, with no spatial
#               pattern at all: -1 / (n - 1), just below 0
#   p_value     from spdep's moran.test(): how often a value this far above
#               `expected` would arise if there were no spatial pattern
#   n_tracts    tracts used
#   no_neighbor tracts with no neighbor in the model (left in, with weight 0)
# ------------------------------------------------------------------------------
moran_residuals <- function(res, tracts, resid = ".resid") {
  shapes <- tracts |>
    select(GEOID) |>
    inner_join(select(res, GEOID, r = all_of(resid)), by = "GEOID") |>
    filter(!is.na(r))

  nb <- poly2nb(shapes, queen = TRUE)                         # step 2
  w  <- nb2listw(nb, style = "W", zero.policy = TRUE)         # step 3
  mt <- moran.test(shapes$r, w, zero.policy = TRUE)

  tibble(
    moran_i     = unname(mt$estimate["Moran I statistic"]),
    expected    = unname(mt$estimate["Expectation"]),
    p_value     = mt$p.value,
    n_tracts    = nrow(shapes),
    no_neighbor = sum(card(nb) == 0)
  )
}

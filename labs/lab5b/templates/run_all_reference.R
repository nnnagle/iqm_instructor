# ==============================================================================
# run_all_reference.R — the REFERENCE run-all script for Lab 5B
#
# Write your own run_all.R first (the handout lists what it must do). Use this
# file only if yours does not work. If you use it, copy it to run_all.R in the
# project root, edit the list of scripts to match YOUR run order, and say so in
# CHANGELOG.md.
#
# To run it: open the project's .Rproj, restart R (Session -> Restart R), then
#   source("run_all.R")
# ==============================================================================

start <- Sys.time()

# In a handoff copy the output folders are empty, and some zip tools drop empty
# folders. Make sure they exist before any script tries to save into them.
dir.create("data_processed", showWarnings = FALSE)
dir.create("figures",        showWarnings = FALSE)
dir.create("tables",         showWarnings = FALSE)

# Run the scripts in order. Each runs in its own new environment
# (local = new.env()), so a script cannot use an object that an earlier script
# created but did not save. If a script fails, R stops here and names it.
#
# EXAMPLE ORDER: replace with YOUR scripts. Start with the first script that
# rebuilds a product from data_raw/ (the rating); the Lab 1A-2A scripts and the
# Lab 1B download scripts are not rerun (see the README).
source("04_rating.R",      local = new.env())
source("05_uncertainty.R", local = new.env())
source("06_evidence.R",    local = new.env())
source("07_model1.R",      local = new.env())
source("08_model2.R",      local = new.env())
source("09_prediction.R",  local = new.env())

# Record the R version and package versions used for this rebuild.
writeLines(capture.output(sessionInfo()), "metadata/session_info.txt")

minutes <- round(as.numeric(difftime(Sys.time(), start, units = "mins")), 1)
message("Rebuild finished in ", minutes, " minutes.")

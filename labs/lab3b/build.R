# ==============================================================================
# Lab 3B assembler.
#
# Sourced by ../../build.R with `config` and `places_data` (path to the PLACES
# tract table) in scope. Produces, under dist/<year>/lab3b/:
#   lab3b_handout.pdf   the handout (separate)
#   project_files/      data + function at project-relative paths
#   project_files.zip   the same, wrapped, for the drag-into-project workflow
# ==============================================================================

if (!exists("config") || !exists("places_data") || is.null(places_data)) {
  stop("Run Lab 3B via the driver:\n  Rscript build.R lab3b\n",
       "(it builds the CDC PLACES tract table this lab ships).",
       call. = FALSE)
}

lab_dir <- file.path("labs", "lab3b")
source(file.path(lab_dir, "manifest.R"), local = TRUE)

out_dir <- file.path(config$dist_dir, "lab3b")
prepare_output_root(out_dir, config$overwrite)

staging <- file.path(out_dir, "project_files")

copy_file(places_data, file.path(staging, manifest$places_dest))

for (dest in names(manifest$project_files)) {
  src <- file.path(lab_dir, manifest$project_files[[dest]])
  copy_file(src, file.path(staging, dest))
}

zip_path <- zip_package(staging)   # -> dist/<year>/lab3b/project_files.zip
emit_handout(file.path(lab_dir, manifest$handout_qmd), out_dir, manifest$handout_stem)

message("Built increment: ", staging)
message("Zipped: ", zip_path)

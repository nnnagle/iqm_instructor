# ==============================================================================
# Lab 3A assembler.
#
# Sourced by ../../build.R with `config`, `moe_data` and `metro_data` (paths to
# the estimate + MOE dataset and the county metro lookup) in scope. Produces,
# under dist/<year>/lab3a/:
#   lab3a_handout.pdf   the handout (separate)
#   project_files/      data + functions + brief template at project-relative paths
#   project_files.zip   the same, wrapped, for the drag-into-project workflow
# ==============================================================================

if (!exists("config") || !exists("moe_data") || is.null(moe_data) ||
    !exists("metro_data") || is.null(metro_data)) {
  stop("Run Lab 3A via the driver:\n  Rscript build.R lab3a\n",
       "(it builds the MOE dataset and county metro lookup this lab ships).",
       call. = FALSE)
}

lab_dir <- file.path("labs", "lab3a")
source(file.path(lab_dir, "manifest.R"), local = TRUE)

out_dir <- file.path(config$dist_dir, "lab3a")
prepare_output_root(out_dir, config$overwrite)

staging <- file.path(out_dir, "project_files")

copy_file(moe_data, file.path(staging, manifest$moe_dest))
copy_file(metro_data, file.path(staging, manifest$metro_dest))

for (dest in names(manifest$project_files)) {
  src <- file.path(lab_dir, manifest$project_files[[dest]])
  copy_file(src, file.path(staging, dest))
}

zip_path <- zip_package(staging)   # -> dist/<year>/lab3a/project_files.zip
emit_handout(file.path(lab_dir, manifest$handout_qmd), out_dir, manifest$handout_stem)

message("Built increment: ", staging)
message("Zipped: ", zip_path)

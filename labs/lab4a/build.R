# ==============================================================================
# Lab 4A assembler.
#
# Lab 4A ships no data, so it can build standalone or via ../../build.R.
# Produces, under dist/<year>/lab4a/:
#   lab4a_handout.pdf   the handout (separate)
#   project_files/      the Module 4 report template at its project-relative path
#   project_files.zip   the same, wrapped, for the drag-into-project workflow
# ==============================================================================

if (!exists("config")) {
  source("config.R")
  for (f in list.files("R", full.names = TRUE, pattern = "\\.R$")) source(f)
}

lab_dir <- file.path("labs", "lab4a")
source(file.path(lab_dir, "manifest.R"), local = TRUE)

out_dir <- file.path(config$dist_dir, "lab4a")
prepare_output_root(out_dir, config$overwrite)

staging <- file.path(out_dir, "project_files")

for (dest in names(manifest$project_files)) {
  src <- file.path(lab_dir, manifest$project_files[[dest]])
  copy_file(src, file.path(staging, dest))
}

zip_path <- zip_package(staging)   # -> dist/<year>/lab4a/project_files.zip
emit_handout(file.path(lab_dir, manifest$handout_qmd), out_dir, manifest$handout_stem)

message("Built increment: ", staging)
message("Zipped: ", zip_path)

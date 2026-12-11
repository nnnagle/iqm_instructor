# ==============================================================================
# Small filesystem helpers shared across builders.
# ==============================================================================

safe_dir_create <- function(path) {
  if (!dir.exists(path)) dir.create(path, recursive = TRUE)
  invisible(path)
}


# Write character vector as UTF-8, one element per line, whatever the session
# locale. The bytes are written as-is to a binary connection: a connection opened
# with encoding = "UTF-8" re-encodes from the native encoding, and under a
# non-UTF-8 locale (e.g. POSIX) that truncated lines at the first non-ASCII
# character (an em dash in the README title).
write_lines_utf8 <- function(x, path) {
  con <- file(path, open = "wb")
  on.exit(close(con), add = TRUE)
  writeLines(enc2utf8(as.character(x)), con = con, useBytes = TRUE)
  invisible(path)
}


# Copy a file, creating the destination directory if needed. Errors loudly
# rather than silently skipping a missing source.
copy_file <- function(from, to) {
  if (!file.exists(from)) {
    stop("Cannot copy missing file: ", from, call. = FALSE)
  }
  safe_dir_create(dirname(to))
  ok <- file.copy(from, to, overwrite = TRUE)
  if (!ok) stop("Failed to copy ", from, " -> ", to, call. = FALSE)
  invisible(to)
}

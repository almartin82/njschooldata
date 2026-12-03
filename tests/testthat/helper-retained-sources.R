# Definitions only. Each test gets a verified private copy, cleaned at teardown.
retained_program_path <- function(name, .local_envir = parent.frame()) {
  inventory <- njschooldata:::.nj_shipped_artifacts()
  matches <- Filter(function(a) identical(basename(a$storage$path), name), inventory)
  if (length(matches) != 1L) stop("Missing retained test source: ", name)
  copy <- withr::local_tempfile(fileext = paste0(".", tools::file_ext(name)),
                               .local_envir = .local_envir)
  njschooldata:::.nj_with_retained(matches[[1L]]$artifact_id, function(path) {
    if (!file.copy(path, copy)) stop("Cannot copy retained test source: ", name)
  })
  copy
}

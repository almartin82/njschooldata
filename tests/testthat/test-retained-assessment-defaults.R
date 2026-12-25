test_that("science, ACCESS and pooled legacy requests all name held originals", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  grid <- get_assessment_selectors()
  grid <- subset(grid, type %in% c("assessment_legacy", "assessment_access") |
    (type == "assessment" & subject == "science"))
  for (i in seq_len(nrow(grid))) {
    r <- grid[i, ]
    url <- if (r$type == "assessment_legacy") {
      .legacy_assessment_source_url(r$end_year, as.integer(r$grade))
    } else resolve_source_url(if (r$type == "assessment_access") "access" else "parcc",
      r$end_year, grade = if (r$grade == "all") NULL else as.integer(r$grade), subject = r$subject)
    a <- .nj_release_lookup(url)
    # A file the package does not redistribute is recorded by address and digest.
    recorded <- .publisher_sources()
    recorded <- recorded[recorded$url == url, ]
    if (is.null(a) && nrow(recorded) == 1L) {
      expect_match(recorded$sha256, "^[a-f0-9]{64}$")
      expect_gt(as.numeric(recorded$byte_length), 0)
      next
    }
    expect_false(is.null(a), info = url)
    if (!is.null(a)) {
      expect_identical(a$lineage$kind, "source")
      expect_match(a$sha256, "^[a-f0-9]{64}$")
      expect_gt(a$byte_length, 0)
    }
  }
  coverage <- .nj_available_years_coverage()
  held <- subset(coverage, type %in% c("assessment_legacy", "assessment_access"))
  expect_identical(held$end_year[held$mode != "package"], 2026L)
  registry <- subset(get_data_registry(family = "assessment"),
    source_id == "legacy_nj_assessment_results")
  expect_identical(registry$end_year, 2004:2014)
  expect_true(all(registry$status == "served" & registry$mode == "package"))
  expect_equal(registry$n_source_files, c(4L, 4L, rep(7L, 9L)))
})

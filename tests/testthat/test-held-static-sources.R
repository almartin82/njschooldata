test_that("every advertised ACCESS, NJGPA and ESSA year has held publisher workbooks", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  types <- c("assessment_access", "assessment_njgpa", "essa_chronic_absence")
  coverage <- .nj_available_years_coverage()
  coverage <- coverage[coverage$type %in% types, ]
  expect_true(all(coverage$mode == "package"))
  for (i in seq_len(nrow(coverage))) {
    urls <- .nj_year_source_urls(coverage$type[i], coverage$end_year[i])
    for (url in urls) {
      a <- .nj_release_lookup(url)
      expect_false(is.null(a), info = url)
      expect_identical(a$lineage$kind, "source")
      expect_gt(a$byte_length, 0)
      expect_match(a$sha256, "^[a-f0-9]{64}$")
    }
  }
})

test_that("all held static workbooks parse with no publisher or release transport", {
  local_nj_offline_transport()
  skip_if_not(identical(Sys.getenv("NJSCHOOLDATA_HELD_COVERAGE_TESTS"), "true"),
              "Explicit seeded held-source integration run required")
  withr::local_options(njschooldata.release_sources = TRUE)
  withr::local_envvar(c(http_proxy = "http://127.0.0.1:9", https_proxy = "http://127.0.0.1:9",
                        NJSCHOOLDATA_OFFLINE = "true"))
  for (year in get_source_years("access")) expect_gt(nrow(fetch_access(year)), 0)
  for (year in get_source_years("njgpa")) {
    for (subject in c("ela", "math")) expect_gt(nrow(fetch_njgpa(year, subject)), 0)
  }
  for (year in get_source_years("essa_chronic_absence")) {
    expect_gt(nrow(fetch_essa_chronic_absenteeism(year)), 0)
  }
})

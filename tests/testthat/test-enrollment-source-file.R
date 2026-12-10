test_that("enrollment names its publisher workbook in wide and tidy rows", {
  local_nj_offline_transport()
  path <- system.file("extdata", "test-fixtures", "source-adapters", "enrollment-2020.zip", package = "njschooldata")
  bytes <- readBin(path, "raw", n = file.info(path)$size)
  testthat::local_mocked_bindings(.default_source_request = function(url, dest, timeout) {
    writeBin(bytes, dest)
    list(status_code = 200L, final_url = url, content_type = "application/zip")
  })
  withr::local_options(njschooldata.release_sources = FALSE)
  for (tidy in c(FALSE, TRUE)) {
    x <- fetch_enr(2020, tidy = tidy)
    expect_gt(nrow(x), 0)
    expect_true("source_file" %in% names(x))
    expect_identical(unique(x$source_file), "enrollment_1920_fixture.xlsx")
    if (tidy) {
      rollup <- enr_grade_aggs(x)
      expect_identical(unique(rollup$source_file), "enrollment_1920_fixture.xlsx")
    }
  }
})

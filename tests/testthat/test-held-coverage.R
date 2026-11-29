test_that("runtime release opt-out does not change the installed catalogue", {
  local_nj_offline_transport()
  coverage <- .nj_available_years_coverage()
  withr::local_options(njschooldata.release_sources = FALSE)
  expect_identical(.nj_available_years_coverage(), coverage)
})

test_that("removing one manifest binding changes a held cell to live", {
  local_nj_offline_transport()
  held <- .nj_held_source_urls()
  url <- ell_enr_zip_url(2026L)
  expect_true(url %in% held)
  local_mocked_bindings(.nj_held_source_urls = function() setdiff(held, url),
                        .package = "njschooldata")
  coverage <- .nj_available_years_coverage()
  expect_identical(coverage$mode[coverage$type == "ell" & coverage$end_year == 2026L], "live")
  expect_identical(coverage$mode[coverage$type == "enrollment" & coverage$end_year == 2026L], "live")
  expect_identical(coverage$mode[coverage$type == "sped_share" & coverage$end_year == 2026L], "live")
})

test_that("every package cell parses its verified held sources with transport denied", {
  local_nj_offline_transport()
  expect_nj_held_cells()
})

test_that("the 2011 graduation publication is credited to its fetcher year", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  source <- .nj_release_lookup(.graduation_source_descriptor(2011L)$url)
  expect_identical(source$selectors$end_year, "2011")
})

test_that("held-file integrity failures survive finance and ELL composition", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  root <- withr::local_tempdir(pattern = "njschooldata-tampered-")
  withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = root,
                      NJSCHOOLDATA_OFFLINE = "true")
  .historical_store(root, create = TRUE)
  urls <- c(tges_url_for_year(2023L), ell_enr_zip_url(2019L),
            resolve_source_url("state_aid", 2022L)[["archive"]])
  for (url in urls) {
    a <- .nj_release_lookup(url)
    expect_false(is.null(a), info = url)
    # Tamper only a private store copy; never alter the shared source store.
    writeBin(charToRaw("PKtampered"), file.path(root, "blobs", a$sha256))
  }
  expect_error(get_finance_spending_result(2022L), class = "historical_integrity_error")
  expect_error(get_raw_ell_result(2019L), class = "historical_integrity_error")
  expect_error(get_finance_revenue_result(2022L), class = "historical_integrity_error")
  err <- tryCatch(get_raw_ell_result(2019L), error = identity)
  expect_error(source_status_from_condition(err), class = "historical_integrity_error")
  expect_error(source_result_from_condition(err), class = "historical_integrity_error")
  expect_error(transform_source_result(new_source_result(data = data.frame(x = 1), source_status = "actual"),
    function(x) stop(err)), class = "historical_integrity_error")
})

test_that("unclassified fetcher defects are not upstream failures", {
  local_nj_offline_transport()
  defect <- function(...) stop("local parser defect")
  local_mocked_bindings(fetch_tges = defect, fetch_state_aid = defect,
                        fetch_enr = defect, .package = "njschooldata")
  expect_error(get_finance_spending_result(2022L), "local parser defect")
  expect_error(get_finance_revenue_result(2022L), "local parser defect")
  expect_error(get_raw_ell_result(2019L), "local parser defect")
})

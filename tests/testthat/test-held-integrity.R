test_that("optional DFG acquisition preserves held-file integrity failures", {
  local_nj_offline_transport()
  local_mocked_bindings(
    tges_composition = function(...) data.frame(
      county_name = "Test county", district_id = "0010",
      district_name = "Test district", group = "Test group",
      end_year = 2024L, budgetary_pp = NA_real_
    ),
    .tges_latest_ade = function(...) NULL,
    tges_revenue_mix = function(...) NULL,
    fetch_dfg = function(...) .nj_release_call(function() {
      .historical_error("integrity", "Held DFG workbook failed verification")
    }),
    .package = "njschooldata"
  )
  expect_error(tges_find_peers(list(), district_id = "0010"),
               class = "historical_integrity_error")
})

test_that("Start Strong preserves the publisher's uppercase state rows", {
  local_nj_offline_transport()
  local_held_files()
  source <- .assessment_extra_sources()
  source <- source[source$type == "assessment_start_strong" &
                     source$end_year == 2023 & source$test_code == "ELA05", ]
  expect_equal(nrow(source), 1L)
  path <- printed_file(source$url)
  sheet <- readxl::excel_sheets(path)
  expect_length(sheet, 1L)
  raw <- readxl::read_excel(path, sheet = sheet[[1L]], col_types = "text",
                            range = readxl::cell_limits(c(3L, 1L), c(NA, 14L)))
  coordinates <- which(raw[[1L]] == "STATE" & !is.na(raw[[8L]])) + 3L
  expect_gt(length(coordinates), 0L)
  served <- fetch_start_strong(2023, "ELA05")
  state <- served[served$source_row %in% coordinates, ]
  expect_identical(as.integer(state$source_row), as.integer(coordinates))
  expect_true(all(state$county_id == "STATE"))
  expect_true(all(state$is_state))
  expect_false(any(state$is_district | state$is_school))
  expect_true(all(is.na(state$district_id) & is.na(state$school_id)))
})

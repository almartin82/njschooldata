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

test_that("the fall 2020 pilot serves its printed district totals", {
  x <- fetch_start_strong(2021)
  expect_equal(nrow(x), 659L)
  expect_true(all(x$is_district & x$subgroup == "Total" & !x$publisher_repeated))
  one <- x[x$district_id == "032900" & x$test_code == "ALG01", ]
  expect_equal(c(one$valid_scores, one$pct_l1, one$pct_l2, one$pct_l3), c(202, 31, 25, 44))
  masked <- x[x$valid_scores_token %in% "*", ]
  expect_true(nrow(masked) == 84L && all(is.na(masked$valid_scores) & is.na(masked$pct_l1)))
})

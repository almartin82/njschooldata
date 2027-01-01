# Every row of the 2025 ACCESS workbook, a held-file check of 2026, and
# printed 2026 rows from a cut of the workbook read from its public address.
test_that("every 2025 ACCESS cell equals the printed cell", {
  local_nj_offline_transport()
  local_held_files()
  path <- printed_file(resolve_source_url("access", end_year = 2025))
  sheets <- c("Kindergarten", paste("Grade", 1:12))
  printed <- dplyr::bind_rows(lapply(sheets, function(sheet) {
    x <- printed_cells(path, sheet, 4L)
    state <- tolower(trimws(x[[1L]])) == "state"
    district <- !state & grepl("District Total", x[[6L]])
    data.frame(
      testing_year = 2025, grade = sub("^Grade ", "", sub("Kindergarten", "K", sheet)),
      county_id = x[[1L]], school_name = x[[6L]],
      valid_scores = printed_number(x[[7L]]),
      pct_l1 = printed_number(x[[8L]]), pct_l2 = printed_number(x[[9L]]),
      pct_l3 = printed_number(x[[10L]]), pct_l4 = printed_number(x[[11L]]),
      pct_l5 = printed_number(x[[12L]]), pct_l6 = printed_number(x[[13L]]),
      is_state = state, is_district = district, is_school = !state & !district
    )
  }))
  expect_printed(fetch_access(2025), printed, "ACCESS 2025")
})

test_that("2026 ACCESS state, district and school rows equal the printed cells", {
  local_nj_offline_transport()
  local_printed_slice("access-2026")
  # ACCESS_ELLS_DataFile_2025_26.xlsx, sheets Kindergarten (rows 483, 485, 523,
  # 1463) and Grade 10 (rows 223, 226, 238, 644). Rows 485 and 223 print "*".
  printed <- data.frame(
    testing_year = 2026, grade = rep(c("K", "10"), each = 4L),
    county_id = rep(c("13", "13", "13", "State"), 2L),
    district_id = rep(c("3570", "3570", "3570", NA), 2L),
    school_id = c("170", "220", NA, NA, "010", "040", NA, NA),
    valid_scores = c(23, NA, 792, 13342, NA, 209, 680, 8318),
    pct_l1 = c(60.9, NA, 71.1, 74, NA, 13.4, 36.2, 24.4),
    pct_l2 = c(8.7, NA, 9, 8.1, NA, 31.1, 27.9, 26.8),
    pct_l3 = c(0, NA, 5.3, 6.1, NA, 43.1, 28.1, 34.7),
    pct_l4 = c(21.7, NA, 7.7, 5.2, NA, 11.5, 7.1, 12.6),
    pct_l5 = c(8.7, NA, 6.9, 6.6, NA, 1, 0.7, 1.4),
    pct_l6 = c(0, NA, 0, 0, NA, 0, 0, 0.1),
    is_state = rep(c(FALSE, FALSE, FALSE, TRUE), 2L),
    is_district = rep(c(FALSE, FALSE, TRUE, FALSE), 2L),
    is_school = rep(c(TRUE, TRUE, FALSE, FALSE), 2L)
  )
  expect_printed(fetch_access(2026), printed, "ACCESS 2026")
  expect_printed(fetch_access(2026, grade = "10"), printed[5:8, ], "ACCESS 2026 grade 10")
})

test_that("the oldest held school tests carry the requested year", {
  local_nj_offline_transport()
  local_held_files()
  expect_identical(unique(fetch_early_assessment(2002, "GEPA")$testing_year), 2002L)
  expect_identical(unique(fetch_hspt(2001)$testing_year), 2001L)
})

test_that("the held 2026 ACCESS file serves offline", {
  local_nj_offline_transport()
  local_held_files()
  out <- fetch_access(2026, grade = "K")
  state <- out[out$is_state, ]
  expect_equal(state$valid_scores, 13342)
  expect_equal(state$pct_l1, 74)
})

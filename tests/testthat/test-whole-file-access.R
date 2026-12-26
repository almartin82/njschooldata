# Every row of the 2025 ACCESS workbook, the newest one the package holds.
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

test_that("the oldest held school tests carry the requested year", {
  local_nj_offline_transport()
  local_held_files()
  expect_identical(unique(fetch_early_assessment(2002, "GEPA")$testing_year), 2002L)
  expect_identical(unique(fetch_hspt(2001)$testing_year), 2001L)
})

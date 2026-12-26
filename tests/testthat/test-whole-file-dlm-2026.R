# Every labelled row of the three spring 2026 DLM workbooks.
test_that("every labelled 2026 DLM cell equals the printed cell", {
  local_nj_offline_transport()
  local_held_files()
  sources <- utils::read.csv(system.file("extdata", "dlm-sources.csv",
                                         package = "njschooldata"))
  for (subject in c("ela", "math", "science")) {
    url <- sources$url[sources$end_year == 2026 & sources$subject == subject]
    path <- printed_file(url)
    sheets <- setdiff(readxl::excel_sheets(path), "Overview")
    printed <- dplyr::bind_rows(lapply(sheets, function(sheet) {
      x <- printed_cells(path, sheet, 4L)
      x <- x[!is.na(x[[8L]]), ]
      state <- x[[1L]] == "State"
      data.frame(
        end_year = 2026, grade = sub("^.*?([0-9]+)$", "\\1", sheet, perl = TRUE),
        county_id = x[[1L]], district_id = x[[3L]], school_id = x[[5L]],
        subgroup = x[[8L]], valid_scores = printed_number(x[[9L]]),
        pct_l1 = printed_number(x[[10L]]), pct_l2 = printed_number(x[[11L]]),
        pct_l3 = printed_number(x[[12L]]), pct_l4 = printed_number(x[[13L]]),
        is_state = state
      )
    }))
    printed$grade <- as.character(as.integer(printed$grade))
    served <- fetch_dlm(2026, subject)
    expect_printed(served, printed, paste("DLM 2026", subject))
    expect_equal(sum(served$is_state + served$is_district + served$is_school), nrow(served))
  }
})

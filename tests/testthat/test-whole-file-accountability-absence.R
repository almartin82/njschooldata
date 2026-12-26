# Every row of the Chronic Absenteeism sheet in the six held accountability
# workbooks. The columns are the percent of students not chronically absent.
test_that("every accountability absence row is served, the first ones included", {
  local_nj_offline_transport()
  local_held_files()
  columns <- c("asian_pacific", "black", "ed", "hispanic", "ell",
               "native_american", "multiracial", "swd", "white", "total")
  heading <- c(`2017` = 2L, `2018` = 2L, `2019` = 2L, `2022` = 6L, `2023` = 7L, `2024` = 7L)
  rows <- c(`2017` = 2105L, `2018` = 2088L, `2019` = 2088L, `2022` = 2361L,
            `2023` = 2362L, `2024` = 2360L)
  for (year in names(heading)) {
    path <- printed_file(resolve_source_url("essa_chronic_absence", as.integer(year)))
    x <- printed_cells(path, "Chronic Absenteeism", heading[[year]])
    printed <- data.frame(testing_year = as.integer(year), county_id = x[[1L]],
                          district_id = x[[2L]], school_id = x[[3L]],
                          configuration = x[[4L]])
    for (i in seq_along(columns)) {
      printed[[paste0("attendance_", columns[i])]] <- printed_number(x[[4L + i]])
    }
    printed$chronic_absenteeism_total <- 100 - printed$attendance_total
    served <- fetch_absence(as.integer(year), type = "essa", use_cache = FALSE)
    expect_equal(nrow(served), rows[[year]], info = year)
    expect_printed(served, printed, year)
    # A cell holding TRUE is not a rate of 1.
    if (year == "2022") expect_true(all(is.na(served$attendance_native_american)))
    first <- served[1L, ]
    expect_identical(paste(first$county_id, first$district_id, first$school_id), "01 0010 050")
  }
})

# Every six-year cell of the held 2024-25 school database.
test_that("every 2025 six-year school cell equals the printed cell", {
  local_nj_offline_transport()
  local_held_files()
  printed <- printed_six_year_2025("school")
  served <- suppressWarnings(fetch_6yr_grad_rate(2025))
  expect_printed(served, printed, "2025 six years, schools")

  # 435 schools by 17 groups; the other cells print "Fewer than 10 students in
  # the cohort."
  measures <- c("grad_rate_6yr", "continuing_rate", "non_continuing_rate", "persistence_rate")
  expect_equal(c(nrow(served), sum(!is.na(served[measures]))), c(7395L, 13816L))

  # Database_SchoolDetail.xlsx, sheet GraduationCohortProfile: rows 39 (Atlantic
  # City High School) and 7026 (Science Park High School), All Students.
  total <- served[served$subgroup == "total population", ]
  pin <- function(district, school) {
    unlist(total[total$district_id == district & total$school_id == school, measures],
           use.names = FALSE)
  }
  expect_equal(pin("0110", "010"), c(85.6, 0, 14.4, 85.6))
  expect_equal(pin("3570", "055"), c(98.2, 0, 1.8, 98.2))
})

test_that("grade rollups require every published operand", {
  local_nj_offline_transport()
  archive <- retained_program_path("enrollment-2024.zip")
  workbook <- unzip(archive, exdir = withr::local_tempdir())
  source <- readxl::read_excel(workbook, sheet = "State", skip = 2)
  grades <- c("Ninth Grade", "Tenth Grade", "Eleventh Grade", "Twelfth Grade")
  printed <- source$Total[match(grades, source$Grade)]
  expect_false(anyNA(printed))

  x <- fetch_enr(2024, tidy = TRUE, use_cache = FALSE)
  x <- x[x$is_state & x$subgroup == "total_enrollment" &
           x$grade_level %in% c("09", "10", "11", "12"), ]
  expect_equal(x$n_students[match(c("09", "10", "11", "12"), x$grade_level)], printed)
  complete <- enr_grade_aggs(x)
  expect_equal(complete$n_students[complete$grade_level == "HS"], sum(printed))

  # Mask one real publisher operand and keep the other grades unchanged.
  x$n_students[x$grade_level == "09"] <- NA_real_
  masked <- enr_grade_aggs(x)
  expect_true(is.na(masked$n_students[masked$grade_level == "HS"]))
})

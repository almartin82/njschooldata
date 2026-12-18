# 2023-24 and 2024-25 postsecondary enrollment rates come from NJDOE's
# standalone workbooks, held in the package's release assets and read offline.
# Pinned cells are copied from the printed workbook cells.

test_that("class of 2025 and 2024 school rows match the printed 2024-25 workbook", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  x <- fetch_postsecondary_enrollment(2025, level = "school")

  expect_setequal(unique(paste(x$measurement_window, x$class_year)),
                  c("fall 2025", "16_month 2024"))

  ns <- x[x$is_school & x$school_id == "960" & x$district_id == "7320" &
            x$subgroup == "total population", ]
  expect_true(all(ns$is_charter))
  expect_identical(ns$school_name[[1]], "North Star Academy Charter School")
  fall <- ns[ns$measurement_window == "fall", ]
  month16 <- ns[ns$measurement_window == "16_month", ]
  expect_identical(nrow(fall), 1L)
  expect_identical(nrow(month16), 1L)
  # Printed "82.0% - 84.6%" (fall, class of 2025) and "84.7% - 87.3%" (16 months, class of 2024).
  expect_identical(c(fall$enrolled_any_lower, fall$enrolled_any_upper), c(82, 84.6))
  expect_identical(c(month16$enrolled_any_lower, month16$enrolled_any_upper), c(84.7, 87.3))
  expect_identical(fall$value_format, "range")
  expect_identical(fall$enrolled_4yr_lower, 96)
  expect_identical(fall$enrolled_in_state_lower, 63.1)

  state <- x[x$is_state & x$subgroup == "total population" & x$measurement_window == "fall", ]
  expect_identical(nrow(state), 1L)
  expect_identical(c(state$enrolled_any_lower, state$enrolled_any_upper), c(67.5, 69.5))
  expect_true(is.na(state$district_id))
})

test_that("class of 2024 fall and class of 2023 16-month rows match the 2023-24 workbook", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  x <- fetch_postsecondary_enrollment(2024, level = "school")
  ns <- x[x$is_school & x$school_id == "960" & x$district_id == "7320" &
            x$subgroup == "total population", ]
  fall <- ns[ns$measurement_window == "fall", ]
  month16 <- ns[ns$measurement_window == "16_month", ]
  expect_identical(fall$class_year, 2024L)
  expect_identical(month16$class_year, 2023L)
  expect_identical(c(fall$enrolled_any_lower, fall$enrolled_any_upper), c(82.3, 84.8))
  # Printed "89.0-91.8%".
  expect_identical(c(month16$enrolled_any_lower, month16$enrolled_any_upper), c(89, 91.8))
  expect_identical(month16$enrolled_in_state_lower, 61)
})

test_that("a printed below-10 percent cell keeps only its upper bound", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  x <- fetch_postsecondary_enrollment(2025, level = "school")
  p <- x[x$is_school & x$school_id == "055" & x$district_id == "4050" &
           x$subgroup == "students with disabilities" & x$measurement_window == "fall", ]
  expect_identical(nrow(p), 1L)
  expect_true(is.na(p$enrolled_any_lower))
  expect_identical(p$enrolled_any_upper, 10)
  expect_identical(p$value_format, "below")
})

test_that("district level drops school rows but keeps district and state rows", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  d <- fetch_postsecondary_enrollment(2025, level = "district")
  expect_false(any(d$is_school))
  expect_true(any(d$is_district))
  expect_true(any(d$is_state))
})

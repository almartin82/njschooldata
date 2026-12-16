test_that("ACCESS statewide results survive and end markers do not", {
  for (district in c("State", NA_character_)) {
    x <- data.frame(county = c("State", "end of worksheet"), county_name = NA_character_,
                    district = c(district, NA_character_), district_name = NA_character_,
                    school = NA_character_, school_name = NA_character_,
                    valid = c("10022", NA), l1 = c("22.9", NA), l2 = c("16.9", NA),
                    l3 = c("28.5", NA), l4 = c("26.3", NA), l5 = c("5.0", NA),
                    l6 = c("0.5", NA), grade = "5")
    y <- process_access(x, 2024)
    expect_identical(y$is_state, TRUE)
    expect_false(y$is_school | y$is_district)
    expect_true(is.na(y$district_id))
    expect_equal(y$valid_scores, 10022)
    expect_equal(y$pct_l1, 22.9)
  }
})

test_that("2004 NJASK omits the science filler only in the untested grades", {
  wide <- data.frame(TOTAL_POPULATION_SCIENCE_Scale_Score_Mean = 0,
                     TOTAL_POPULATION_MATHEMATICS_Scale_Score_Mean = 202)
  local_mocked_bindings(standard_assess = function(...) wide,
                        fetch_gepa = function(...) wide, .package = "njschooldata")
  for (grade in 3:4) expect_identical(fetch_old_nj_assess(2004, grade), wide[2])
  expect_identical(fetch_old_nj_assess(2004, 8), wide)
  expect_identical(fetch_old_nj_assess(2005, 4), wide)
})

test_that("zero HSPA means with no valid scores remain distinguishable", {
  wide <- data.frame(Testing_Year = c(2004, 2005, 2007, 2007), Grade = 11,
    County_Code = "17", District_Code = "2390", School_Code = "050",
    District_Name = "District", School_Name = "School",
    TOTAL_POPULATION_LANGUAGE_ARTS_Number_of_Valid_Scale_Scores = c(0, 0, NA, 90),
    TOTAL_POPULATION_LANGUAGE_ARTS_Scale_Score_Mean = c(0, 0, 0, 220))
  x <- tidy_nj_assess("HSPA", wide)
  expect_identical(x$scale_score_mean_zero_fill, c(TRUE, TRUE, TRUE, FALSE))
  expect_equal(x$scale_score_mean, c(NA, NA, NA, 220))
  expect_equal(x$number_valid_scale_scores, c(0, 0, NA, 90))
})

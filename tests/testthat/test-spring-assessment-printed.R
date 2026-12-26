# Whole files from older spring tests: PARCC 2015 grade 3 ELA, whose District
# Factor Group rows are not districts, and 2019 grade 5 science, which prints
# "English Learners".
test_that("every PARCC 2015 grade 3 ELA cell is served and no group is a district", {
  local_nj_offline_transport()
  local_held_files()
  url <- resolve_source_url("parcc", 2015, grade = 3L, subject = "ela")
  x <- printed_cells(printed_file(url), 1L, 3L)
  state <- toupper(x[[1L]]) == "STATE"
  group <- toupper(x[[1L]]) == "DFG"
  blank <- is.na(x[[5L]])
  labels <- c(
    "ALL STUDENTS" = "total_population", "WHITE" = "white",
    "AFRICAN AMERICAN" = "black", "ASIAN" = "asian", "HISPANIC" = "hispanic",
    "AMERICAN INDIAN" = "american_indian",
    "NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER" = "pacific_islander",
    "OTHER" = "other", "FEMALE" = "female", "MALE" = "male",
    "STUDENTS WITH DISABLITIES" = "special_education",
    "STUDENTS WITH DISABILITIES" = "special_education",
    "SE ACCOMMODATION" = "sped_accomodations",
    "ECONOMICALLY DISADVANTAGED" = "ed", "NON ECON. DISADVANTAGED" = "non_ed",
    "NON-ECON. DISADVANTAGED" = "non_ed",
    "ENGLISH LANGUAGE LEARNERS" = "lep_current_former",
    "CURRENT - ELL" = "lep_current", "FORMER - ELL" = "lep_former"
  )
  expect_true(all(toupper(x[[9L]]) %in% names(labels)))
  printed <- data.frame(
    testing_year = 2015, county_id = ifelse(state, "99", x[[1L]]),
    subgroup = unname(labels[toupper(x[[9L]])]),
    number_enrolled = printed_number(x[[10L]]),
    number_not_tested = printed_number(x[[11L]]),
    number_of_valid_scale_scores = printed_number(x[[12L]]),
    scale_score_mean = printed_number(x[[13L]]),
    pct_l1 = printed_number(x[[14L]]), pct_l2 = printed_number(x[[15L]]),
    pct_l3 = printed_number(x[[16L]]), pct_l4 = printed_number(x[[17L]]),
    pct_l5 = printed_number(x[[18L]]),
    is_state = state, is_dfg = group,
    is_district = !state & !group & blank, is_school = !state & !group & !blank
  )
  served <- suppressWarnings(fetch_parcc(2015, 3, "ela", tidy = TRUE))
  expect_printed(served, printed, "PARCC 2015 ELA 3")
  expect_true(any(served$is_dfg & served$district_id %in% "DFG Not Designated"))
})

test_that("every spring 2019 grade 5 science cell is served under the usual names", {
  local_nj_offline_transport()
  local_held_files()
  x <- printed_cells(
    printed_file(resolve_source_url("parcc", 2019, grade = 5L, subject = "science")), 1L, 3L
  )
  labels <- c(
    "All Students" = "total_population", "White" = "white",
    "African American" = "black", "Asian" = "asian", "Hispanic" = "hispanic",
    "American Indian" = "american_indian", "Native Hawaiian" = "pacific_islander",
    "Other" = "other", "Female" = "female", "Male" = "male",
    "Students With Disabilities" = "special_education",
    "SE Accommodation" = "sped_accomodations",
    "Economically Disadvantaged" = "ed", "Non-Econ. Disadvantaged" = "non_ed",
    "English Learners" = "lep_current_former",
    "Current - ELL" = "lep_current", "Former - ELL" = "lep_former"
  )
  expect_true(all(x[[8L]] %in% names(labels)))
  printed <- data.frame(
    testing_year = 2019, subgroup = unname(labels[x[[8L]]]),
    number_of_valid_scale_scores = printed_number(x[[11L]]),
    scale_score_mean = printed_number(x[[12L]]),
    pct_l1 = printed_number(x[[13L]]), pct_l2 = printed_number(x[[14L]]),
    pct_l3 = printed_number(x[[15L]]), pct_l4 = printed_number(x[[16L]])
  )
  served <- suppressWarnings(fetch_parcc(2019, 5, "science", tidy = TRUE))
  expect_printed(served, printed, "NJSLA science 5 2019")
  # State row "English Learners": 11,676 valid scores, mean 142.
  state <- served[served$is_state & served$subgroup == "lep_current_former", ]
  expect_equal(state$number_of_valid_scale_scores, 11676)
  expect_equal(state$scale_score_mean, 142)
})

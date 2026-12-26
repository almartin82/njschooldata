# Every row and cell of the held class of 2025 four-year file and of the held
# four- and five-year files for the classes of 2012 to 2019, every six-year cell
# of the 2025 district and state database, and printed rows of the 2025 rates
# crossed by student group.
test_that("every class of 2025 four-year cell equals the printed cell", {
  local_nj_offline_transport()
  local_held_files()
  url <- .graduation_source_descriptor(2025L, "4 year")$url
  x <- printed_cells(printed_file(url), 1L, 6L)
  groups <- c(
    "All Students" = "total", "White" = "white",
    "Black or African American" = "black", "Hispanic/Latino" = "hispanic",
    "Asian, Native Hawaiian, or Pacific Islander" = "asian",
    "American Indian or Alaska Native" = "american indian",
    "Two or More Races" = "multiracial", "Female" = "female", "Male" = "male",
    "Non-Binary/Undesignated Gender" = "non-binary/undesignated gender",
    "Economically Disadvantaged Students" = "economically disadvantaged",
    "Students with Disabilities" = "students with disabilities",
    "Multilingual Learners" = "multilingual learners",
    "Students Experiencing Homelessness" = "students experiencing homelessness",
    "Students in Foster Care" = "students in foster care",
    "Military-Connected Students" = "military-connected students",
    "Migrant Students" = "migrant students"
  )
  expect_setequal(unique(x[[7L]]), names(groups))
  state <- x[[1L]] == "99"
  printed <- data.frame(
    end_year = 2025, county_id = x[[1L]], district_id = x[[3L]],
    school_id = x[[5L]], subgroup = unname(groups[x[[7L]]]),
    grad_rate = printed_number(x[[8L]]) / 100,
    cohort_count = printed_number(x[[9L]]), graduated_count = printed_number(x[[10L]]),
    is_state = state, is_district = !state & x[[5L]] == "888",
    is_school = !state & x[[5L]] != "888"
  )
  served <- suppressWarnings(fetch_grad_rate(2025))
  expect_printed(served, printed, "class of 2025, four years")

  # Rows by level, and the all-student cohort, counted from the workbook.
  expect_equal(c(sum(served$is_state), sum(served$is_district), sum(served$is_school)),
               c(17L, 5423L, 7378L))
  all_students <- served$subgroup == "total"
  expect_equal(served$cohort_count[served$is_state & all_students], 110955)

  row <- utils::tail(which(served$is_school & !is.na(served$grad_rate)), 1L)
  planted <- served
  planted$grad_rate[row] <- planted$grad_rate[row] + 0.01
  expect_match(printed_differences(planted, printed), "grad_rate: 1 cells")
  expect_length(printed_differences(served[-row, ], printed), 1L)
  planted <- served
  planted$subgroup[row - 0:1] <- served$subgroup[row - 1:0]
  expect_match(printed_differences(planted, printed), "subgroup: 2 cells")
})

test_that("both printed rates are served for the classes of 2012 to 2019", {
  local_nj_offline_transport()
  local_held_files()
  filled <- 0L
  for (year in 2012:2019) {
    file <- .graduation_source_descriptor(year, "5 year")
    x <- printed_cells(printed_file(file$url), 1L, as.integer(file$skip) + 1L)
    rates <- ncol(x) - 1:0
    if (year == 2016) rates <- 7:8
    printed <- data.frame(
      end_year = year, county_id = x[[1L]], district_id = x[[3L]],
      grad_rate = printed_number(x[[rates[2L]]]) / 100,
      four_yr_grad_rate = printed_number(x[[rates[1L]]]) / 100
    )
    served <- suppressWarnings(fetch_grad_rate(year, "5 year"))
    expect_printed(served, printed, paste("class of", year, "five years"))
    expect_false(any(grepl("^end of", served$county_id, ignore.case = TRUE)))
    if (!year %in% 2013:2014) filled <- filled + sum(!is.na(served$four_yr_grad_rate))
  }
  # The printed four-year rates that were missing before version 0.11.11.
  expect_equal(filled, 3048L)
  # Cohort2019 file, statewide row: 90.6 after four years, 92.2 after five.
  state <- served[served$is_state, ]
  expect_equal(c(state$four_yr_grad_rate, state$grad_rate), c(0.906, 0.922))
})

test_that("every 2025 six-year district and state cell equals the printed cell", {
  local_nj_offline_transport()
  local_held_files()
  path <- printed_file(resolve_source_url("grate_6yr", 2025L, level = "district"))
  x <- printed_cells(path, "GraduationCohortProfile", 4L)
  x <- x[x[[6L]] == "6-Year", ]
  groups <- c(
    "All Students" = "total population", "White" = "white",
    "Black or African American" = "black", "Hispanic/Latino" = "hispanic",
    "Asian, Native Hawaiian, or Pacific Islander" = "asian",
    "American Indian Or Alaska Native" = "american indian",
    "Two or More Races" = "multiracial", "Female" = "female", "Male" = "male",
    "Non-Binary/undesignated gender" = "non-binary/undesignated gender",
    "Economically disadvantaged students" = "economically disadvantaged",
    "Students with disabilities" = "students with disabilities",
    "Multilingual learners" = "limited english proficiency",
    "Students experiencing homelessness" = "students experiencing homelessness",
    "Students in foster care" = "students in foster care",
    "Military-connected students" = "military-connected students",
    "Migrant students" = "migrant students"
  )
  expect_setequal(unique(x[[7L]]), names(groups))
  state <- x[[1L]] == "State"
  # Each measure is a district column followed by a state column. District rows
  # repeat the state rate beside their own; only the state rows are served from it.
  rate <- function(column) {
    printed_rate(ifelse(state, x[[column + 1L]], x[[column]]))
  }
  printed <- data.frame(
    end_year = 2025, county_id = ifelse(state, "99", x[[1L]]),
    district_id = ifelse(state, "9999", x[[3L]]), subgroup = unname(groups[x[[7L]]]),
    grad_rate_6yr = rate(8L), continuing_rate = rate(10L),
    non_continuing_rate = rate(12L), persistence_rate = rate(14L),
    is_state = state, is_district = !state, is_school = FALSE
  )
  served <- suppressWarnings(fetch_6yr_grad_rate(2025, level = "district"))
  expect_printed(served, printed, "2025 six years")
  expect_equal(c(sum(served$is_state), sum(served$is_district)), c(17L, 5423L))

  # Database_DistrictStateDetail.xlsx, sheet GraduationCohortProfile: row 16308
  # (state) and row 5496 (Newark), All Students.
  measures <- c("grad_rate_6yr", "continuing_rate", "non_continuing_rate", "persistence_rate")
  total <- served[served$subgroup == "total population", ]
  expect_equal(unlist(total[total$is_state, measures], use.names = FALSE),
               c(93.2, 1.0, 5.8, 94.2))
  expect_equal(unlist(total[total$district_id == "3570", measures], use.names = FALSE),
               c(88.9, 1.5, 9.6, 90.4))
})

test_that("2025 rates crossed by student group equal the printed cells", {
  local_nj_offline_transport()
  local_printed_slice("graduation-crosstab-2025")
  # Sheet "Cohort 2025 4-Year", rows 75464, 77480, 77481, 80936, 81042, 239048,
  # 239049 and 239151. Row 75464 prints "N" and row 77481 prints "*".
  printed <- data.frame(
    end_year = 2025, cohort_years = 4,
    county_id = c(rep("13", 5L), rep("99", 3L)),
    district_id = c(rep("3570", 5L), rep("9999", 3L)),
    school_id = c("004", "055", "055", "888", "888", "999", "999", "999"),
    subgroup = c("total population", "total population", "students with disabilities",
                 "total population", NA, "total population",
                 "students with disabilities", NA),
    gender = c(rep("all", 4L), "female", "all", "all", "female"),
    race_ethnicity = c(rep("all", 4L), "hispanic", "all", "all", "hispanic"),
    lep_status = c(rep("all", 4L), "not limited english proficiency", "all", "all",
                   "limited english proficiency"),
    disability_status = c("all", "all", "students with disabilities", "all",
                          "students with disabilities", "all",
                          "students with disabilities", "students with disabilities"),
    grad_rate = c(NA, 0.99, NA, 0.90, 0.735, 0.918, 0.824, 0.797),
    grad_rate_federal = c(NA, 0.99, NA, 0.872, 0.449, 0.889, 0.656, 0.56),
    grad_rate_token = c("N", "99", "*", "90", "73.5", "91.8", "82.4", "79.7"),
    grad_rate_federal_token = c("N", "99", "*", "87.2", "44.9", "88.9", "65.6", "56"),
    is_state = rep(c(FALSE, TRUE), c(5L, 3L)),
    is_district = c(FALSE, FALSE, FALSE, TRUE, TRUE, FALSE, FALSE, FALSE),
    is_school = rep(c(TRUE, FALSE), c(3L, 5L))
  )
  served <- fetch_grad_rate_crosstab(2025)
  expect_printed(served, printed, "class of 2025 by crossed group")

  # The same workbook holds the class of 2024 after five years and of 2023 after
  # six. Rows 239048 and 239049 of their sheets: state, all students and students
  # with disabilities.
  later <- function(end_year, years) {
    x <- fetch_grad_rate_crosstab(end_year, cohort_years = years)
    expect_true(all(x$is_state))
    c(x$grad_rate, x$grad_rate_federal)
  }
  expect_equal(later(2024, 5), c(0.929, 0.845, 0.891, 0.621))
  expect_equal(later(2023, 6), c(0.932, 0.864, 0.92, 0.798))
})

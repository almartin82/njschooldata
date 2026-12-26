# Every row and cell of the held class of 2025 four-year file and of the held
# four- and five-year files for the classes of 2012 to 2019.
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

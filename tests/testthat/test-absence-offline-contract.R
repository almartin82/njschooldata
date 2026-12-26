test_that("absence subgroup and tidy contracts are offline", {
  input <- c(
    "total population", "economically disadvantaged", "black",
    "limited english proficiency", "students with disabilities"
  )
  expect_identical(
    standardize_absence_subgroups(input),
    c("total", "econ_disadv", "black", "lep", "special_ed")
  )

  out <- tidy_absence(data.frame(
    end_year = 2024L,
    subgroup = input,
    chronically_absent_rate = c(10, 20, 12, 18, 22)
  ))
  expect_identical(out$subgroup, c(
    "total", "econ_disadv", "black", "lep", "special_ed"
  ))
})

test_that("absence validation fails before any source request", {
  expect_error(fetch_absence(2024, type = "invalid"), "type must be one of")
  expect_error(fetch_absence(2024, type = "ESSA"), "type must be one of")
})

local_absence_offline <- function(.env = parent.frame()) {
  local_nj_offline_transport(.env)
  withr::local_options(njschooldata.release_sources = TRUE, .local_envir = .env)
  withr::local_envvar(NJSCHOOLDATA_OFFLINE = "true", .local_envir = .env)
}

test_that("2017 school zeros beside a masked target are missing and flagged", {
  local_absence_offline()
  d <- fetch_absence(2017, use_cache = FALSE)
  # 2016-17 Database_SchoolDetail.xlsx, ChronicAbsenteeism, Emma C Attales
  # (01-0010-050): row 6 English Learners prints rate 0, target "**"; row 10
  # Two or More Races prints rate 0, target 8.30; row 8 Schoolwide prints 9.30.
  row <- function(group) {
    d[d$county_id == "01" & d$district_id == "0010" & d$school_id == "050" &
        d$subgroup == group, ]
  }
  expect_identical(row("lep")$chronically_absent_rate, NA_real_)
  expect_true(row("lep")$zero_rate_withheld)
  expect_identical(row("multiracial")$chronically_absent_rate, 0)
  expect_false(row("multiracial")$zero_rate_withheld)
  expect_identical(row("total")$chronically_absent_rate, 9.3)

  # 637 zeros sit beside a printed target. 26 of them are at schools that did
  # not report attendance and are missing too.
  expect_equal(sum(d$zero_rate_withheld), 6539L)
  expect_equal(sum(d$zero_rate_unreported), 26L)
  expect_equal(sum(d$chronically_absent_rate %in% 0), 637L - 26L)
  expect_equal(sum(!is.na(d$chronically_absent_rate)), 21079L - 6539L - 26L)
})

test_that("the withheld-zero rule stops if a masked row prints a rate", {
  rows <- data.frame(target = c("**", "8.30", "**"),
                     chronically_absent_rate = c(0, 0, NA))
  expect_identical(.chronic_absence_zero_withheld(rows, 2017L, "school"),
                   c(TRUE, FALSE, FALSE))
  expect_false(any(.chronic_absence_zero_withheld(rows, 2017L, "district")))
  expect_false(any(.chronic_absence_zero_withheld(rows, 2018L, "school")))
  rows$chronically_absent_rate[1] <- 5.3
  expect_error(.chronic_absence_zero_withheld(rows, 2017L, "school"),
               "does not hold")
})

test_that("a multi-year request refuses unpublished years as fetch_absence() does", {
  local_absence_offline()
  message_of <- function(expr) tryCatch(expr, error = conditionMessage)
  for (type in c("chronic", "by_grade", "days_absent", "essa")) {
    single <- message_of(fetch_absence(2001, type = type))
    expect_match(single, "is not published for end_year 2001. Supported years: 201", fixed = TRUE)
    expect_identical(message_of(fetch_absence_multi(c(2001, 2002), type = type)), single)
    # One unpublished year stops the whole request.
    expect_identical(message_of(fetch_absence_multi(c(2001, 2024), type = type)), single)
  }
  expect_identical(message_of(fetch_absence_multi(2099)), message_of(fetch_absence(2099)))

  # allow_partial = TRUE names the missing year and serves the other one.
  expect_warning(
    both <- fetch_absence_multi(c(2001, 2017), level = "district", allow_partial = TRUE),
    "missing: 2001/chronic/district [not_published]", fixed = TRUE
  )
  one <- fetch_absence(2017, level = "district")
  expect_gt(nrow(one), 0L)
  expect_equal(as.data.frame(both), as.data.frame(one), ignore_attr = TRUE)
  expect_identical(attr(both, "missing_years"), 2001L)
})

test_that("statewide chronic absence by grade is read from the state column", {
  local_absence_offline()
  grades <- c("PK", "KG", as.character(1:12))
  state <- function(year) {
    d <- fetch_absence(year, level = "district", type = "by_grade", use_cache = FALSE)
    d <- d[d$is_state, ]
    label <- sub("^Grade ", "", d$grade_level)
    expect_setequal(label, grades)
    expect_equal(nrow(d), 14L)
    expect_false(any(d$is_district | d$is_school))
    d$chronically_absent_rate[match(grades, label)]
  }
  # Database_DistrictStateDetail.xlsx, StatePercent in ChronicAbsByGrade
  # (2016-17) and ChronicAbsenteeismRate_State in ChronicAbsenteeismGrade
  # (2024-25), PK, KG and grades 1 to 12.
  expect_equal(state(2017), c(30.6, 12.5, 9.0, 7.8, 7.2, 7.0, 6.9, 8.0, 8.7,
                              9.5, 10.9, 12.1, 14.0, 20.1))
  expect_equal(state(2025), c(29.9, 17.8, 14.3, 12.7, 11.6, 11.2, 11.3, 12.1,
                              13.3, 14.2, 14.3, 15.7, 17.0, 21.0))
  expect_error(fetch_absence(2016, type = "by_grade"), "not published")
})

test_that("statewide chronic absence by grade is complete in every printed year", {
  if (!identical(Sys.getenv("SCHOOLDATA_TEST_TIER"), "full")) {
    skip("full tier: set SCHOOLDATA_TEST_TIER=full")
  }
  local_absence_offline()
  # Printed statewide grade 12 rate, same workbook and sheet family.
  grade_12 <- c(`2018` = 21, `2019` = 19, `2021` = 16, `2022` = 24,
                `2023` = 22, `2024` = 21)
  for (year in names(grade_12)) {
    d <- fetch_absence(as.integer(year), level = "district", type = "by_grade",
                       use_cache = FALSE)
    d <- d[d$is_state, ]
    expect_equal(nrow(d), 14L, info = year)
    expect_false(anyNA(d$chronically_absent_rate), info = year)
    expect_equal(d$chronically_absent_rate[d$grade_level == "12"],
                 grade_12[[year]], info = year)
  }
})

test_that("school workbooks flag every row as a school, code 997 included", {
  local_absence_offline()
  # 2016-17 Database_SchoolDetail.xlsx: ChronicAbsenteeism row 23488 is the
  # Schoolwide rate, 12.10, of Philip's Academy Charter School of Paterson,
  # whose school code is 997. Code 998 is Camden's Promise Charter School.
  d <- fetch_absence(2017, use_cache = FALSE)
  academy <- d[d$county_id == "80" & d$district_id == "6106", ]
  expect_equal(nrow(academy), 10L)
  expect_identical(unique(academy$school_id), "997")
  expect_identical(unique(academy$school_name),
                   "Philip's Academy Charter School of Paterson")
  expect_equal(academy$chronically_absent_rate[academy$subgroup == "total"], 12.1)
  expect_true(all(academy$is_school))
  expect_false(any(academy$is_district))
  expect_true(all(d$is_school))
  expect_false(any(d$is_district | d$is_county | d$is_state))
})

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

  expect_equal(sum(d$zero_rate_withheld), 6539L)
  expect_equal(sum(d$chronically_absent_rate %in% 0), 637L)
  expect_equal(sum(!is.na(d$chronically_absent_rate)), 21079L - 6539L)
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

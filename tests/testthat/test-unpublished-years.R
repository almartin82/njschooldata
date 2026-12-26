# Requests for years outside the valid run stop before any download.
test_that("a year with no recorded reason is refused with the valid years", {
  local_nj_offline_transport()
  refused <- function(expr, year, data, first) {
    expect_error(expr, paste0("`end_year` = ", year, " is not valid for ", data,
                              " data: not published, or not held by this package.\n",
                              "Valid years: ", first), fixed = TRUE)
  }
  refused(fetch_parcc(2010, 3, "ela"), 2010, "parcc", "2015, 2016")
  refused(get_raw_parcc(2010, 3, "ela"), 2010, "parcc", "2015, 2016")
  refused(get_raw_sla(2099, 3, "ela"), 2099, "parcc", "2015, 2016")
  refused(fetch_essa_chronic_absenteeism(2010), 2010, "essa chronic absence", "2017, 2018")
  refused(get_one_rc_database(2002), 2002, "report card", "2012, 2013")
  refused(get_standalone_rc_database(2002), 2002, "report card", "2012, 2013")
  refused(get_merged_rc_database(2002), 2002, "report card", "2012, 2013")

  # Years with a recorded reason, and families that record none, are unchanged.
  message_of <- function(expr) tryCatch(expr, error = conditionMessage)
  expect_identical(
    message_of(validate_end_year(2020, "parcc")),
    paste0("`end_year` = 2020 is not available for parcc data.\n",
           "Assessments were cancelled due to COVID-19.")
  )
  expect_identical(
    message_of(validate_end_year(2010, "njgpa")),
    paste0("`end_year` = 2010 is not valid for njgpa data.\n",
           "Valid years: 2022, 2023, 2024, 2025, 2026")
  )
})

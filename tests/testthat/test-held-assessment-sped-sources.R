test_that("the 2015-2018 IDEA classification archives have package coverage", {
  local_nj_offline_transport()
  coverage <- .nj_available_years_coverage()
  sped <- coverage[coverage$type == "sped", ]
  expect_identical(sped$mode[match(2015:2018, sped$end_year)], rep("package", 4L))
})

test_that("complete published assessment grids have package coverage", {
  local_nj_offline_transport()
  coverage <- .nj_available_years_coverage()
  assessment <- coverage[coverage$type == "assessment", ]
  years <- c(2015:2019, 2022:2026)
  expect_identical(assessment$mode[match(years, assessment$end_year)],
                   rep("package", length(years)))
})

test_that("every ELA grade check follows the grades NJDOE publishes", {
  published <- list("2018" = 3:11, "2019" = 3:10, "2022" = 3:9, "2025" = 3:9, "2026" = 3:9)
  grid <- .parcc_request_grid()
  for (year in names(published)) {
    grades <- published[[year]]
    year <- as.integer(year)
    expect_setequal(grid$grade[grid$end_year == year & grid$subject == "ela"],
                    as.character(grades))
    expect_identical(get_valid_grades("parcc", year),
                     as.character(c(grades, "ALG1", "GEO", "ALG2")))
  }
  expect_error(validate_parcc_call(2022, 10, "ela"), "Grade 10 is not valid")
  expect_silent(validate_parcc_call(2019, 10, "ela"))
})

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
  years <- c(2015:2019, 2026L)
  expect_identical(assessment$mode[match(years, assessment$end_year)],
                   rep("package", length(years)))
})

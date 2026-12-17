test_that("Pride source passage keeps grade and residence counts separate", {
  # PDF page 14, School Description, transcribed from the held FY2025 report.
  passage <- paste(
    "School Name: Pride Academy Charter School",
    "Waiting List for 2025-2026 by grade level Pursuant to N.J.A.C. 6A:11-4.6(a)2",
    "as of Summer 2025: 5th Grade: 30, 6th Grade: 50, 7th Grade: 5 and 8th Grade: 19.",
    "Waitlist within the district/region of residence was 81 and Waitlist of non-resident/region",
    "of residence was 13."
  )
  pages <- c(rep("", 13), passage)
  x <- njschooldata:::.nj_pride_waitlist_pages(pages, "source")
  expect_identical(x$grade, c("5", "6", "7", "8", NA_character_, NA_character_))
  expect_identical(x$n_waitlisted, c(30L, 50L, 5L, 19L, 81L, 13L))
  expect_identical(x$grain, c(rep("grade", 4), rep("residency", 2)))
  expect_identical(x$observation_period, rep("Summer 2025", 6))
  expect_identical(x$source_page, rep(14L, 6))
  expect_true(all(is.na(x$residency[1:4])))
  expect_error(njschooldata:::.nj_pride_waitlist_pages(c(pages, passage), "source"), "ambiguous")
  expect_error(njschooldata:::.nj_pride_waitlist_pages(sub("was 13", "was unknown", pages), "source"), "missing")
})

test_that("Pride source refuses corrupt cached bytes", {
  root <- withr::local_tempdir()
  withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = root, NJSCHOOLDATA_OFFLINE = "true")
  njschooldata:::.historical_store(root, TRUE)
  path <- file.path(root, "blobs", "2dd5f0ffbd5030adbda27d00fe70dc1e6568e5dcc5ad7aab75e6b7b7a298314b")
  writeBin(charToRaw("corrupt"), path)
  expect_error(fetch_pride_waitlist(), class = "historical_integrity_error")
})

test_that("Pride coverage is limited to the reported school year", {
  expect_identical(get_available_years("pride_waitlist"), 2026L)
})

test_that("Community Charter Paterson reads the printed student total only", {
  # PDF page 8, printed page 3, Enrollment Outlook.
  passage <- paste("We are also excited to talk about the potential.",
    "In addition to our current enrollment, as of June 30th, 353 students were on",
    "CCSP's waiting list for the 2025-2026 school year.",
    "The diversity of our student body is reflected below.")
  pages <- c(rep("", 7), paste("2) Enrollment Outlook", passage))
  x <- njschooldata:::.nj_community_paterson_waitlist_pages(pages, "source")
  expect_identical(x$school_name, "Community Charter School of Paterson")
  expect_identical(x$school_year, "2025-2026")
  expect_identical(x$observation_period, "June 30th")
  expect_identical(x$grain, "total")
  expect_true(is.na(x$grade) && is.na(x$residency))
  expect_identical(x$n_waitlisted, 353L)
  expect_identical(x$source_url, "source")
  expect_identical(x$source_page, 8L)
  expect_error(njschooldata:::.nj_community_paterson_waitlist_pages(c(pages, pages), "source"), "ambiguous")
  expect_error(njschooldata:::.nj_community_paterson_waitlist_pages(sub("353", "unknown", pages), "source"), "missing")
})

test_that("Community Charter Paterson rejects corrupt historical bytes", {
  root <- withr::local_tempdir()
  withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = root, NJSCHOOLDATA_OFFLINE = "true")
  njschooldata:::.historical_store(root, TRUE)
  path <- file.path(root, "blobs", "5a6756650f2dd33a9c70401d9b85a5190a25e7c75c2b866f0c37ae3e5de260c8")
  writeBin(charToRaw("corrupt"), path)
  expect_error(fetch_community_paterson_waitlist(), class = "historical_integrity_error")
})

test_that("Community Charter Paterson stops on a missing offline source", {
  root <- withr::local_tempdir()
  withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = root, NJSCHOOLDATA_OFFLINE = "true")
  expect_error(fetch_community_paterson_waitlist(), class = "historical_cold_offline_error")
})

test_that("Community Charter Paterson coverage is limited to the reported year", {
  expect_identical(get_available_years("community_paterson_waitlist"), 2026L)
})

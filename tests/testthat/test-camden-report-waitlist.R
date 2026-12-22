test_that("Camden Prep keeps the printed zero and N/A distinct", {
  # Table 1, PDF page 3.
  page <- paste("Name of charter school Uncommon Schools Camden Prep",
    "Current waiting list for 2024-2025 by grade level 0 Pursuant to N.J.A.C. 6A:11-4.6(a)2",
    "Waitlist within the district/region of residence 0",
    "Waitlist of non-resident district/region of residence N/A")
  x <- njschooldata:::.nj_camden_report_waitlist_pages(c("", "", page), "camden_prep", "source")
  expect_identical(x$school_name, rep("Uncommon Schools Camden Prep", 3))
  expect_identical(x$school_year, rep("2024-2025", 3))
  expect_identical(x$reporting_unit, rep("charter school", 3))
  expect_identical(x$rule, rep("6A:11-4.6(a)2", 3))
  expect_identical(x$observation_period, rep("Current", 3))
  expect_identical(x$source_value, c("0", "0", "N/A"))
  expect_identical(x$n_waitlisted, c(0L, 0L, NA_integer_))
  expect_identical(x$source_page, rep(3L, 3))
  expect_error(njschooldata:::.nj_camden_report_waitlist_pages(c(page, page), "camden_prep", "source"), "ambiguous")
  expect_error(njschooldata:::.nj_camden_report_waitlist_pages(sub(" N/A", " unknown", page), "camden_prep", "source"), "missing")
})

test_that("KIPP reads the Renaissance project table in PDF reading order", {
  # Table 1, PDF page 4, printed page 3.
  page <- paste("Name of charter school KIPP Cooper Norcross, A New Jersey Nonprofit Corporation",
    "Current waiting list for 2022-2023 85 Pursuant to N.J.A.C. 6A:31-4.5(a).",
    "Waitlist within the district/region of 70 residence",
    "Waitlist of non-resident district/region of 15 residence")
  x <- njschooldata:::.nj_camden_report_waitlist_pages(c("", "", "", page), "kipp_cooper_norcross", "source")
  expect_identical(x$school_name, rep("KIPP Cooper Norcross, A New Jersey Nonprofit Corporation", 3))
  expect_identical(x$school_year, rep("2022-2023", 3))
  expect_identical(x$reporting_unit, rep("Renaissance project", 3))
  expect_identical(x$rule, rep("6A:31-4.5(a)", 3))
  expect_identical(x$grain, c("total", "residency", "residency"))
  expect_identical(x$source_value, c("85", "70", "15"))
  expect_identical(x$n_waitlisted, c(85L, 70L, 15L))
  expect_identical(x$source_page, rep(4L, 3))
})

test_that("Camden reports reject missing and corrupt historical bytes", {
  root <- withr::local_tempdir()
  withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = root, NJSCHOOLDATA_OFFLINE = "true")
  expect_error(fetch_camden_prep_waitlist(), class = "historical_cold_offline_error")
  expect_error(fetch_kipp_cooper_norcross_waitlist(), class = "historical_cold_offline_error")
  njschooldata:::.historical_store(root, TRUE)
  for (hash in c("78b53d0640071d555d81dd6335165796f9d84d08a6a550bd028aae22736ea103",
                 "2ed52967168c3066459bb0fd6cd27c7911ac0b2cb1e3290884b4a2bc0ae88e52")) {
    writeBin(charToRaw("corrupt"), file.path(root, "blobs", hash))
  }
  expect_error(fetch_camden_prep_waitlist(), class = "historical_integrity_error")
  expect_error(fetch_kipp_cooper_norcross_waitlist(), class = "historical_integrity_error")
})

test_that("Camden waitlist coverage follows the named reports", {
  expect_identical(get_available_years("camden_prep_waitlist"), 2025L)
  expect_identical(get_available_years("kipp_cooper_norcross_waitlist"), 2023L)
})

test_that("waitlist registry patterns match their published source URLs", {
  registry <- utils::read.csv(system.file("registry", "sources.csv", package = "njschooldata"),
                              colClasses = "character", na.strings = character())
  artifacts <- njschooldata:::.nj_waitlist_artifacts()
  ids <- c(pride_acfr_waitlist = "pride-acfr-2025",
    community_paterson_acfr_waitlist = "community-paterson-acfr-2025",
    camden_prep_waitlist = "camden-prep-2024-annual",
    kipp_cooper_norcross_waitlist = "kipp-cooper-norcross-2022-annual")
  for (source_id in names(ids)) {
    row <- registry[registry$source_id == source_id, , drop = FALSE]
    artifact <- Filter(function(a) identical(a$artifact_id, ids[[source_id]]), artifacts)
    expect_equal(nrow(row), 1L, info = source_id)
    expect_length(artifact, 1L)
    expect_true(grepl(row$match, artifact[[1L]]$source_identity, perl = TRUE), info = source_id)
  }
})

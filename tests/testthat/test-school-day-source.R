test_that("SchoolDay cached sheets require their historical parent", {
  root <- withr::local_tempdir()
  withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = root,
                      NJSCHOOLDATA_OFFLINE = "true")
  withr::local_options(njschooldata.release_sources = TRUE)
  .historical_store(root, create = TRUE)
  url <- get_spr_url(2025, "school")
  artifact <- .nj_release_lookup(url)
  key <- make_cache_key("fetch_spr_data", "SchoolDay", 2025, "school", TRUE)
  previous <- .njsd_cache$data
  enabled <- .njsd_cache$enabled
  withr::defer({ .njsd_cache$data <- previous; .njsd_cache$enabled <- enabled })
  .njsd_cache$enabled <- TRUE
  cache_set(key, data.frame())
  expect_error(fetch_school_day(2025), class = "historical_cold_offline_error")
  writeBin(charToRaw("tampered"), file.path(root, "blobs", artifact$sha256))
  expect_error(fetch_school_day(2025), class = "historical_integrity_error")
})

test_that("2025 SchoolDay agrees with the verified workbook at every CDS", {
  withr::local_options(njschooldata.release_sources = TRUE)
  root <- .historical_root(.nj_release_root())
  artifact <- .nj_release_lookup(get_spr_url(2025, "school"))
  path <- file.path(root, "blobs", artifact$sha256)
  if (!file.exists(path)) skip("2025 school workbook not seeded")
  withr::local_envvar(NJSCHOOLDATA_OFFLINE = "true")
  expect_true(.historical_verify(path, artifact))
  source <- readxl::read_excel(path, sheet = "SchoolDay", skip = 3,
                               col_types = "text")
  source <- source[source$CountyCode != "end of worksheet", ]
  day <- fetch_school_day(2025)
  key <- function(c, d, s) paste(c, d, s, sep = "-")
  source_key <- key(source$CountyCode, source$DistrictCode, source$SchoolCode)
  day_key <- key(day$county_id, day$district_id, day$school_id)
  expect_false(anyDuplicated(source_key) > 0L)
  expect_setequal(day_key, source_key)
  m <- match(day_key, source_key)
  for (pair in list(c("county_name", "CountyName"),
                    c("district_name", "DistrictName"),
                    c("school_name", "SchoolName"),
                    c("school_year", "SchoolYear"),
                    c("typical_start_time", "TypicalStartTime"),
                    c("typical_end_time", "TypicalEndTime"),
                    c("length_of_day", "LengthOfDay"),
                    c("instruction_full_time", "InstructionFullTime"),
                    c("instruction_shared_time", "InstructionSharedTime"))) {
    expect_identical(day[[pair[1]]], source[[pair[2]]][m], info = pair[1])
  }
  # The source prints hours and minutes in the same order in all numeric cells.
  minutes <- function(x) {
    ok <- grepl("^[0-9]+ Hrs\\. [0-9]+ Mins\\.$", x)
    out <- rep(NA_real_, length(x))
    parts <- strsplit(x[ok], " ", fixed = TRUE)
    out[ok] <- vapply(parts, function(p) as.numeric(p[1]) * 60 + as.numeric(p[3]), 0)
    out
  }
  for (pair in list(c("length_of_day_minutes", "LengthOfDay"),
                    c("instruction_full_time_minutes", "InstructionFullTime"),
                    c("instruction_shared_time_minutes", "InstructionSharedTime"))) {
    expect_equal(day[[pair[1]]], minutes(source[[pair[2]]][m]), info = pair[1])
  }
  # SchoolDay row for Buena Regional High School prints shared-time instruction.
  row <- day[day_key == "01-0590-025", ]
  expect_identical(row$instruction_shared_time, "6 Hrs. 30 Mins.")
  expect_equal(row$instruction_shared_time_minutes, 390)
  hits <- .njsd_cache$stats$hits
  expect_equal(fetch_school_day(2025), day)
  expect_gt(.njsd_cache$stats$hits, hits)
  enabled <- .njsd_cache$enabled
  withr::defer({ .njsd_cache$enabled <- enabled })
  .njsd_cache$enabled <- FALSE
  expect_equal(fetch_school_day(2025), day)
})

test_that("the full catalogue declares the school-day years", {
  coverage <- .nj_available_years_coverage()
  day <- coverage[coverage$type == "school_day", ]
  expect_equal(day$end_year, 2017:2025)
  expect_true(all(day$mode == "package" & day$fetcher == "fetch_school_day"))
})

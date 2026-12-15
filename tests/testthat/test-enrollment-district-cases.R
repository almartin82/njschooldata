# Every input below is a retained, checksum-verified NJDOE publication.
local_enr_case_sources <- function(.local_envir = parent.frame()) {
  local_nj_offline_transport(.local_envir)
  withr::local_envvar(c(STATE_SCHOOLDATA_HISTORICAL_ROOT = .historical_root(),
                       NJSCHOOLDATA_OFFLINE = "true"), .local_envir = .local_envir)
  withr::local_options(njschooldata.release_sources = TRUE, .local_envir = .local_envir)
}

district_total_rows <- function(x) {
  x[x$school_id == "999" & x$district_id != "9999" &
      x$program_code == "55" & x$grade_level == "TOTAL" &
      !x$is_district_part & !x$is_publisher_duplicate, ]
}

test_that("split district totals sum the two printed parts without replacing them", {
  local_enr_case_sources()
  # STAT_ENR.CSV (2008/2009) and enr.xls (2010), program 55 / school 999.
  pins <- data.frame(year = c(2008L, 2009L, 2010L, 2010L),
                     district = c("2920", "2920", "2920", "4670"),
                     total = c(5482, 5429, 5363, 5424.5))
  for (year in unique(pins$year)) {
    x <- fetch_enr(year)
    for (i in which(pins$year == year)) {
      all <- x[x$district_id == pins$district[i] & x$school_id == "999", ]
      parts <- all[all$is_district_part, ]
      rolls <- all[all$is_rollup, ]
      expect_gt(nrow(rolls), 0L)
      total <- district_total_rows(all)
      expect_equal(nrow(total), 1L)
      expect_equal(total$row_total, pins$total[i], tolerance = 0)
      expect_equal(nrow(parts[parts$program_code == "55", ]), 2L)
      # Every rolled grade/program/subgroup cell agrees with its two sources.
      counts <- intersect(names(get_enr_types())[unlist(get_enr_types()) == "numeric"], names(x))
      counts <- setdiff(counts, "end_year")
      for (j in seq_len(nrow(rolls))) {
        p <- parts[parts$program_code == rolls$program_code[j] &
                     parts$grade_level %in% rolls$grade_level[j], ]
        expect_equal(nrow(p), 2L)
        for (column in counts) expect_equal(rolls[[column]][j], p[[column]][1] + p[[column]][2])
      }
      tidy <- id_enr_aggs(tidy_enr(all))
      selected <- subset(tidy, is_district & !is_district_part &
                            program_code == "55" & subgroup == "total_enrollment")
      expect_equal(selected$n_students, pins$total[i])
      expect_true(all(selected$value_source == "derived_sum"))
      expect_equal(sum(tidy$is_district_part & tidy$subgroup == "total_enrollment" &
                         tidy$program_code == "55"), 2L)
    }
    if (year == 2010L) {
      school <- subset(x, district_id == "4670" & school_id == "070")
      expect_true(all(school$school_name == "SCHOOL ONE"))
      expect_true(all(school$printed_school_name == "OOL ONE"))
      # Mutation of a real source cell: a missing component must propagate.
      printed <- x[!x$is_rollup, setdiff(names(x), c("source_district_id", "printed_school_name",
        "is_state_operated", "is_rollup", "is_district_part", "is_publisher_duplicate", "district_total_note"))]
      hit <- which(printed$district_id == "4670" & printed$district_name == "SCOTCH PLAINS-FANWOOD SCH" &
                     printed$school_id == "999" & printed$program_code == "55")
      expect_length(hit, 1L)
      printed$row_total[hit] <- NA_real_
      changed <- .enr_district_cases(printed)
      expect_true(is.na(subset(changed, is_rollup & district_id == "4670" & program_code == "55")$row_total))
      absent <- .enr_district_cases(printed[-hit, ])
      expect_equal(nrow(subset(absent, is_rollup & district_id == "4670" & program_code == "55")), 0L)
    }
  }
})

test_that("Katzenbach publisher duplicate is retained but served once at district grain", {
  local_enr_case_sources()
  x <- subset(fetch_enr(2019), district_id == "1431" & school_id == "999")
  total <- district_total_rows(x)
  expect_equal(nrow(total), 1L)
  expect_equal(total$row_total, 77.5)
  expect_equal(total$county_name, "Mercer")
  printed <- subset(x, program_code == "55")
  expect_equal(nrow(printed), 2L)
  expect_equal(printed$row_total, c(77.5, 77.5))
  expect_equal(sum(printed$is_publisher_duplicate), 1L)
  tidy <- id_enr_aggs(tidy_enr(x))
  expect_equal(subset(tidy, is_district & program_code == "55" &
                        subgroup == "total_enrollment")$n_students, 77.5)
  expect_false(any(tidy$is_district & tidy$is_publisher_duplicate))
})

test_that("Rutgers-Douglass never shares New Brunswick district identity", {
  local_enr_case_sources()
  x <- fetch_enr(2000)
  totals <- district_total_rows(x)
  expect_equal(subset(totals, district_id == "3530")$row_total, 4552.5)
  rutgers <- subset(x, county_id == "50" & source_district_id == "3530")
  expect_gt(nrow(rutgers), 0L)
  expect_true(all(rutgers$is_state_operated))
  expect_true(all(rutgers$district_id == "50-3530"))
  expect_equal(subset(district_total_rows(rutgers), district_id == "50-3530")$row_total, 853)
  expect_true(all(startsWith(rutgers$cds_code, "503530")))
  expect_true(all(is.na(rutgers$nces_dist)))
  tidy <- id_enr_aggs(tidy_enr(rutgers))
  expect_equal(subset(tidy, is_district & program_code == "55" &
                        subgroup == "total_enrollment")$n_students, 853)
})

test_that("every served enrollment year has one whole-district total per district", {
  if (!identical(Sys.getenv("SCHOOLDATA_TEST_TIER"), "full")) testthat::skip("full tier: set SCHOOLDATA_TEST_TIER=full")
  local_enr_case_sources()
  for (year in get_available_years("enrollment")) {
    x <- fetch_enr(year)
    totals <- district_total_rows(x)
    expect_gt(nrow(totals), 0L)
    printed_totals <- subset(x, school_id == "999" & district_id != "9999" &
                               program_code == "55" & grade_level == "TOTAL")
    tidy <- id_enr_aggs(tidy_enr(printed_totals))
    whole <- subset(tidy, is_district & !is_district_part & subgroup == "total_enrollment")
    counts <- dplyr::count(whole, district_id, end_year)
    collisions <- counts[counts$n != 1L, ]
    expect_equal(nrow(collisions), 0L, info = paste(capture.output(print(collisions)), collapse = "\n"))
    expect_equal(nrow(whole), nrow(totals))
    # Excluding parts must never erase an entire printed district.
    expect_setequal(totals$district_id,
                    subset(x, school_id == "999" & district_id != "9999" &
                             program_code == "55" & grade_level == "TOTAL")$district_id)
  }
})

# The fixed-width NJASK, GEPA and HSPA files, compared cell for cell with a
# reader that walks the printed column order and does not use the package's
# layout tables.
legacy_url <- function(year, folder, file = "state_summary.txt") {
  paste0("https://www.nj.gov/education/assessment/results/njask/njask",
         sprintf("%02d", year %% 100), "/", folder, "/", file)
}
subjects <- c("language_arts", "mathematics", "science")
scores <- c("partially_proficient", "proficient", "advanced_proficient",
            "scale_score_mean")

# HSPA March 2007: a 40-byte block per group and subject from byte 163.
hspa_2007 <- function(path) {
  groups <- c("total_population", "general_education", "special_education",
              "not_exempt_from_passing", "iep_exempt_from_passing",
              "iep_exempt_from_taking", "lep_current_former", "lep_current",
              "lep_former", "female", "male", "migrant", "nonmigrant", "white",
              "black", "asian", "pacific_islander", "hispanic",
              "american_indian", "other", "ed", "non_ed")
  counts <- c("number_enrolled", "number_not_present", "number_of_voids",
              "number_valid_scale_scores")
  printed_fixed_width(path, 163L, lapply(groups, function(group) {
    # Students exempt from taking the test have classifications, not scale
    # scores, and no mean.
    fields <- if (group == "iep_exempt_from_taking") {
      c(counts[1:3], "number_of_valid_classifications", scores[1:3])
    } else {
      c(counts, scores)
    }
    list(group = group, subjects = subjects, fields = fields)
  }))
}

# NJASK grades 3-4, 2007 and 2008: one enrolled count per group, then a 40-byte
# block per subject that includes the alternate assessment count.
njask_2007 <- function(path) {
  groups <- c("total_population", "general_education", "special_education",
              "lep_current_former", "lep_current", "lep_former", "female",
              "male", "migrant", "nonmigrant", "white", "black", "asian",
              "pacific_islander", "hispanic", "american_indian", "other", "ed",
              "non_ed")
  printed_fixed_width(path, 163L, lapply(groups, function(group) {
    list(group = group, subjects = subjects, shared_enrolled = TRUE,
         fields = c("number_not_present", "number_of_voids", "number_apa",
                    "number_valid_scale_scores", scores))
  }))
}

# NJASK 2011-2014: a 46-byte block per group and subject.
njask_2014 <- function(path) {
  groups <- c("total_population", "general_education", "special_education",
              "lep_current_former", "lep_current", "lep_former", "female",
              "male", "migrant", "nonmigrant", "white", "black", "asian",
              "pacific_islander", "hispanic", "american_indian", "other", "ed",
              "non_ed", "sped_accomodations")
  printed_fixed_width(path, 163L, lapply(groups, function(group) {
    list(group = group, subjects = subjects,
         fields = c("number_enrolled", "number_not_present", "number_of_voids",
                    "number_apa", "number_valid_scale_scores", scores))
  }))
}

fetch_legacy <- function(year, grade) {
  x <- suppressMessages(suppressWarnings(fetch_old_nj_assess(year, grade, tidy = TRUE)))
  expect_identical(unique(x$testing_year), as.integer(year))
  x
}

test_that("every HSPA 2007 cell is served, 0000 filler excepted", {
  local_nj_offline_transport()
  local_held_files()
  printed <- hspa_2007(printed_file(legacy_url(2007, "hspa")))
  filler <- printed$scale_score_mean %in% 0 &
    (is.na(printed$number_valid_scale_scores) | printed$number_valid_scale_scores == 0)
  expect_equal(sum(filler), 39L)
  printed$level_percent_zero_fill <- filler
  printed$scale_score_mean_zero_fill <- filler
  printed[filler, scores] <- NA
  served <- fetch_legacy(2007, 11)
  # The file prints the exempt groups before the English learner groups; the
  # package serves them last. Compare group by group.
  expect_setequal(printed$subgroup, served$subgroup)
  printed <- printed[order(match(printed$subgroup, unique(served$subgroup))), ]
  expect_printed(served, printed, "HSPA 2007")

  # state_summary.txt line 1, bytes 2751-2790:
  # " 80686   985    99 79268 208 662 1302212"
  state <- served[served$is_state & served$subgroup == "non_ed" &
                    served$test_name == "science", ]
  expect_equal(state$number_enrolled, 80686)
  expect_equal(state$number_valid_scale_scores, 79268)
  expect_equal(c(state$partially_proficient, state$proficient,
                 state$advanced_proficient, state$scale_score_mean),
               c(20.8, 66.2, 13.0, 221.2))
})

test_that("HSPA 2004 and 2005 percents are missing where nobody had a score", {
  local_nj_offline_transport()
  local_held_files()
  served <- fetch_legacy(2004, 11)
  expect_equal(sum(served$level_percent_zero_fill), 4801L)
  expect_true(all(is.na(served[served$level_percent_zero_fill, scores])))
  levels <- served[c("partially_proficient", "proficient", "advanced_proficient")]
  expect_equal(sum(rowSums(levels == 0, na.rm = TRUE) == 3), 0L)
  # Newark, Montgomery High School (13-3570-540), general education, language
  # arts: 0 valid scores beside 0000 percents.
  row <- served[served$county_code == "13" & served$district_code == "3570" &
                  served$school_code %in% "540" & served$subgroup == "general_education" &
                  served$test_name == "language_arts", ]
  expect_equal(row$number_valid_scale_scores, 0)
  expect_true(row$level_percent_zero_fill)
  expect_true(is.na(row$proficient))
  # A 0 beside other printed levels is a measured 0.
  expect_gt(sum(served$advanced_proficient %in% 0), 0L)
})

test_that("every NJASK grade 3 2007 cell is served", {
  local_nj_offline_transport()
  local_held_files()
  printed <- njask_2007(printed_file(legacy_url(2007, "njask3")))
  served <- fetch_legacy(2007, 3)
  expect_printed(served, printed, "NJASK 3 2007")
  expect_gt(sum(served$special_needs %in% "Y"), 0L)
  # The comparison fails for one wrong cell or one lost row.
  row <- utils::tail(which(served$is_school & !is.na(served$number_apa)), 1L)
  planted <- served
  planted$number_apa[row] <- planted$number_apa[row] + 1
  expect_match(printed_differences(planted, printed), "number_apa: 1 cells")
  expect_length(printed_differences(served[-row, ], printed), 1L)
})

test_that("every NJASK grade 8 2014 cell is served and groups are not districts", {
  local_nj_offline_transport()
  local_held_files()
  printed <- njask_2014(printed_file(legacy_url(2014, "njask8")))
  served <- fetch_legacy(2014, 8)
  expect_printed(served, printed, "NJASK 8 2014")
  groups <- served[served$county_code %in% c("NS", "SN", "N"), ]
  expect_equal(nrow(groups), 180L)
  expect_false(any(groups$is_state | groups$is_dfg | groups$is_district | groups$is_school))
  # The two special needs groups add to the state, so they are not districts.
  tested <- function(rows) {
    sum(served$number_valid_scale_scores[rows & served$subgroup == "total_population" &
                                           served$test_name == "mathematics"])
  }
  expect_equal(tested(served$county_code %in% c("NS", "SN")), tested(served$is_state))
})

test_that("every other NJASK 2014 grade and the 2008 group counts are served", {
  local_nj_offline_transport()
  if (!identical(Sys.getenv("SCHOOLDATA_TEST_TIER"), "full")) {
    skip("full tier: set SCHOOLDATA_TEST_TIER=full")
  }
  local_held_files()
  for (grade in 3:7) {
    expect_printed(fetch_legacy(2014, grade),
                   njask_2014(printed_file(legacy_url(2014, paste0("njask", grade)))),
                   paste("NJASK 2014", grade))
  }
  for (year in 2007:2008) for (grade in 3:4) {
    expect_printed(fetch_legacy(year, grade),
                   njask_2007(printed_file(legacy_url(year, paste0("njask", grade)))),
                   paste("NJASK", year, grade))
  }
})

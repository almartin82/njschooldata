test_that("2017 SPR keeps printed credential codes distinct from blank counts", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  withr::local_envvar(NJSCHOOLDATA_OFFLINE = "true")
  for (level in c("school", "district")) {
    raw <- fetch_spr_data("IndustryValuedCredentialsEarned", 2017, level)
    typed <- fetch_industry_credentials(2017, level)
    expect_true(all(is.na(typed$students_enrolled)))
    expect_identical(typed$earned_one_credential, raw$students_with_at_least_one_credential_earned)
    expect_identical(typed$credentials_earned, raw$industry_credentials_earned)

    # 2016-17 school E5:F6 and district D5:E6. The two totals occupy
    # separate rows. NJDOE prints N in the school file and leaves blanks
    # in the district file. Both workbooks mask Manufacturing on row 8.
    other <- if (level == "school") "N" else NA_character_
    atlantic <- typed[typed$county_id == "01" & typed$district_id == "0120", ]
    people <- atlantic[atlantic$career_cluster == "Total non-duplicated number of students**", ]
    awards <- atlantic[atlantic$career_cluster == "Total number of credentials earned in all clusters", ]
    expect_identical(people$earned_one_credential, "310")
    expect_identical(people$credentials_earned, other)
    expect_identical(awards$earned_one_credential, other)
    expect_identical(awards$credentials_earned, "310")
    masked <- typed[typed$county_id == "01" & typed$district_id == "1310" &
                      typed$career_cluster == "Manufacturing", ]
    expect_identical(masked$earned_one_credential, "*")
    expect_identical(masked$credentials_earned, "*")
  }
})

test_that("2025 SPR school credential rates match published Total keys and counts", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  withr::local_envvar(NJSCHOOLDATA_OFFLINE = "true")
  rates <- fetch_spr_data("IndustryValuedCredentials", 2025, "school")
  clusters <- fetch_industry_credentials(2025, "school")
  totals <- clusters[clusters$career_cluster == "Total", ]
  cds <- function(x) paste(x$county_id, x$district_id, x$school_id, sep = "-")
  expect_equal(nrow(rates), 454L)
  expect_equal(nrow(clusters), 2320L)
  expect_identical(unique(rates$school_year), "2024-25")
  expect_true(all(clusters$end_year == 2025 & clusters$is_school))
  expect_false(anyDuplicated(cds(rates)) > 0L)
  expect_false(anyDuplicated(cds(totals)) > 0L)
  expect_setequal(cds(rates), cds(totals))

  # Database_SchoolDetail.xlsx, IndustryValuedCredentials H10:J10.
  # Oakcrest's school and district percentages differ.
  oakcrest <- rates[cds(rates) == "01-1790-050", ]
  expect_identical(oakcrest$industry_valued_credentials_school, "1.1%")
  expect_identical(oakcrest$industry_valued_credentials_district, "1.6%")
  expect_identical(oakcrest$industry_valued_credentials_state, "3.0%")

  # IndustryValuedCredClusters I7:K7, I16:K16 and I37:K37.
  counts <- function(id) {
    row <- totals[cds(totals) == id, ]
    c(row$students_enrolled, row$earned_one_credential, row$credentials_earned)
  }
  expect_identical(counts("01-0110-010"), c("323", "Less than 10", "Less than 10"))
  expect_identical(counts("01-0120-010"), c("1502", "530", "612"))
  expect_identical(counts("01-1960-050"), c("No CTE Program Enrollment", "n/a", "n/a"))

  # I30 and J34:K34 are suppressed even though nearby cells use text bounds.
  architecture <- clusters[clusters$career_cluster == "Architecture & Construction", ]
  expect_identical(architecture$students_enrolled[cds(architecture) == "01-1790-050"], "*")
  cedar <- architecture[cds(architecture) == "01-1790-060", ]
  expect_identical(cedar$earned_one_credential, "*")
  expect_identical(cedar$credentials_earned, "*")

  # Database_DistrictStateDetail.xlsx, rate row 327 and cluster row 1859.
  district <- fetch_spr_data("IndustryValuedCredentials", 2025, "district")
  breakdown <- fetch_industry_credentials(2025, "district")
  overall <- breakdown[breakdown$career_cluster == "Total", ]
  cd <- function(x) paste(x$county_id, x$district_id)
  expect_equal(sum(district$is_district), 322L)
  expect_false(anyDuplicated(cd(district)) > 0L)
  expect_false(anyDuplicated(cd(overall)) > 0L)
  expect_setequal(cd(district), cd(overall))
  expect_setequal(cd(rates), cd(district[district$is_district, ]))
  at <- match(cd(rates), cd(district))
  expect_identical(rates$industry_valued_credentials_district,
                   district$industry_valued_credentials_district[at])
  expect_identical(rates$industry_valued_credentials_state,
                   district$industry_valued_credentials_state[at])
  expect_identical(district$industry_valued_credentials_state[district$is_state], "3.0%")
  expect_identical(overall$earned_one_credential[overall$is_state], "12741")
  expect_identical(overall$credentials_earned[overall$is_state], "15473")
})

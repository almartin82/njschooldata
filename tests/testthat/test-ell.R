# ==============================================================================
# Tests for fetch_ell() — NJ English Learner population data
# ==============================================================================
#
# Source comparisons use retained NJ DOE Fall Enrollment files offline.
# Additional schema and pipeline tests require the live opt-in.
# ==============================================================================

# canonical tidy contract column order
ell_cols <- c(
  "end_year",
  "county_id", "county_name",
  "district_id", "district_name",
  "school_id", "school_name",
  "cds_code", "nces_dist", "nces_sch",
  "is_state", "is_district", "is_school", "is_charter",
  "grade_level", "el_status", "subgroup", "subgroup_std",
  "n_students", "total_enrollment", "pct_of_enrollment",
  "n_students_lower", "n_students_upper", "suppressed"
)

# Reuse a count-complete year across the live checks.
ell_2025 <- if (live_tests_enabled()) {
  tryCatch(suppressWarnings(fetch_ell(2025)), error = function(e) NULL)
} else NULL
have_2025 <- !is.null(ell_2025) && nrow(ell_2025) > 0


# ------------------------------------------------------------------------------
# Offline tests (no network)
# ------------------------------------------------------------------------------

test_that("get_available_ell_years returns a sane integer range", {
  yrs <- get_available_ell_years()
  expect_true(is.integer(yrs))
  expect_true(2006 %in% yrs)
  expect_true(2025 %in% yrs)
  expect_equal(min(yrs), 2006)
  expect_false(2005 %in% yrs)
})

test_that("an out-of-range single-year request fails explicitly", {
  expect_error(fetch_ell(2005), "not valid for ell data")
})

test_that("the internal empty EL contract remains correctly typed", {
  e <- empty_ell_frame()
  expect_equal(names(e), ell_cols)
  expect_equal(nrow(e), 0L)
  expect_type(e$n_students, "double")
  expect_type(e$pct_of_enrollment, "double")
  expect_type(e$district_id, "character")
  expect_type(e$is_state, "logical")
})

test_that("EL subgroup values standardize offline", {
  expect_equal(standardize_subgroup("total"), "total_enrollment")
})

test_that("empty EL frames carry subgroup_std after subgroup", {
  e <- empty_ell_frame()
  expect_true("subgroup_std" %in% names(e))
  expect_equal(
    which(names(e) == "subgroup_std"),
    which(names(e) == "subgroup") + 1L
  )
})

test_that("with_status does not weaken strict single-year validation", {
  expect_error(
    fetch_ell(2005, with_status = TRUE),
    "not valid for ell data"
  )
})

test_that("ell_locate_cols handles the EL/MLL rename and percent spacing", {
  modern <- ell_locate_cols(c("Total Enrollment", "Multilingual Learners",
                              "%Multilingual Learners"))
  expect_equal(modern$count, "Multilingual Learners")
  expect_equal(modern$pct, "%Multilingual Learners")

  legacy <- ell_locate_cols(c("English Learners", "% English Learners"))
  expect_equal(legacy$count, "English Learners")
  expect_equal(legacy$pct, "% English Learners")

  pct_only <- ell_locate_cols(c("Total Enrollment", "%English Learners"))
  expect_true(is.na(pct_only$count))
  expect_equal(pct_only$pct, "%English Learners")
})


# ------------------------------------------------------------------------------
# Schema
# ------------------------------------------------------------------------------

test_that("fetch_ell emits exactly the canonical columns in order", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  expect_equal(names(ell_2025), ell_cols)
})

test_that("el_status and subgroup carry the documented constant values", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  expect_equal(unique(ell_2025$el_status), "current")
  expect_equal(unique(ell_2025$subgroup), "total")
  expect_equal(unique(ell_2025$grade_level), "TOTAL")
})

test_that("entity flags are mutually exclusive and cover every row", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  flagsum <- ell_2025$is_state + ell_2025$is_district + ell_2025$is_school
  expect_true(all(flagsum == 1))
  expect_equal(sum(ell_2025$is_state), 1L)
})


# ------------------------------------------------------------------------------
# Data quality
# ------------------------------------------------------------------------------

test_that("counts and percentages are finite and non-negative", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  n <- ell_2025$n_students[!is.na(ell_2025$n_students)]
  expect_true(all(is.finite(n)))
  expect_true(all(n >= 0))

  p <- ell_2025$pct_of_enrollment[!is.na(ell_2025$pct_of_enrollment)]
  expect_true(all(is.finite(p)))
  expect_true(all(p >= 0 & p <= 100))
})

test_that("no duplicate rows per entity x el_status x subgroup", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  dupes <- ell_2025 %>%
    dplyr::count(cds_code, el_status, subgroup, grade_level) %>%
    dplyr::filter(n > 1)
  expect_equal(nrow(dupes), 0L)
})

test_that("suppression bounds equal the point value (NJ does not suppress EL)", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  has_count <- !is.na(ell_2025$n_students)
  expect_true(all(ell_2025$n_students_lower[has_count] == ell_2025$n_students[has_count]))
  expect_true(all(ell_2025$n_students_upper[has_count] == ell_2025$n_students[has_count]))
  # where the count is NA (percent-only years), the bounds are NA too
  expect_true(all(is.na(ell_2025$n_students_lower[!has_count])))
})


# ------------------------------------------------------------------------------
# Aggregation + fidelity
# ------------------------------------------------------------------------------

test_that("2025 EL counts match the state and Newark cells and reconcile exactly", {
  local_nj_offline_transport()
  data <- fetch_ell(2025)
  # enrollment_2425.xlsx, State T20 (All Grades) and District BD313/E313.
  state <- dplyr::filter(data, is_state)
  newark <- dplyr::filter(data, is_district, county_id == "13", district_id == "3570")
  expect_equal(nrow(state), 1L)
  expect_equal(nrow(newark), 1L)
  expect_false(state$suppressed)
  expect_false(newark$suppressed)
  expect_equal(state$n_students, 155304, tolerance = 0)
  expect_equal(newark$n_students, 12623, tolerance = 0)
  expect_equal(newark$total_enrollment, 43980, tolerance = 0)
  expect_equal(sum(data$n_students[data$is_district]), state$n_students, tolerance = 0)

  # The share is computed from counts, with no rounding to published percentages.
  d <- dplyr::filter(data, !is.na(n_students), total_enrollment > 0)
  expect_gt(nrow(d), 0L)
  share <- 100 * d$n_students / d$total_enrollment
  expect_lt(max(abs(d$pct_of_enrollment - share)), 1e-12)
})

test_that("EL counts never exceed total enrollment", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  d <- ell_2025 %>% dplyr::filter(!is.na(n_students), !is.na(total_enrollment))
  expect_true(all(d$n_students <= d$total_enrollment + 1e-6))
})


# ------------------------------------------------------------------------------
# Percent-only COVID-era years (2020-2022 district/school)
# ------------------------------------------------------------------------------

test_that("2021 publishes a real statewide count but percent-only districts", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  withr::local_envvar(NJSCHOOLDATA_OFFLINE = "true")
  ell_2021 <- fetch_ell(2021)
  st <- ell_2021 %>% dplyr::filter(is_state)
  expect_equal(nrow(st), 1L)
  expect_false(st$suppressed)
  expect_equal(st$n_students, 95059, tolerance = 0) # enrollment_2021.xlsx, State K21
  # district counts are not published for 2021 -> NA, but the share is
  dist <- ell_2021 %>% dplyr::filter(is_district)
  expect_gt(nrow(dist), 0L)
  expect_true(all(is.na(dist$n_students)))
  expect_true(all(!is.na(dist$pct_of_enrollment)))
})


# ------------------------------------------------------------------------------
# Pinned real values (trace to published NJ DOE enrollment files)
# ------------------------------------------------------------------------------

test_that("2015 statewide EL counts match the published total row", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  withr::local_envvar(NJSCHOOLDATA_OFFLINE = "true")
  # enr.xlsx, SQL Results Z26224 (LEP) and W26224 (ROW_TOTAL).
  st15 <- dplyr::filter(fetch_ell(2015), is_state)
  expect_equal(nrow(st15), 1L)
  expect_false(st15$suppressed)
  expect_equal(st15$n_students, 70119, tolerance = 0)
  expect_equal(st15$total_enrollment, 1369379, tolerance = 0)
})

test_that("fetch_ell_multi requires partial opt-in for unavailable years", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  expect_error(fetch_ell_multi(c(2004, 2025)), class = "njsd_not_published")
  m <- fetch_ell_multi(c(2004, 2025), allow_partial = TRUE)
  expect_true(all(m$end_year == 2025))
  expect_identical(
    get_source_results(m)$source_status,
    c("not_published", "actual")
  )
})

test_that("tidy = FALSE returns the wide per-entity frame with el_count", {
  skip_if_no_live_tests()
  skip_if_not(have_2025, "NJ DOE enrollment source unavailable")
  w <- fetch_ell(2025, tidy = FALSE)
  expect_true("el_count" %in% names(w))
  expect_true("el_pct" %in% names(w))
  expect_false("n_students" %in% names(w))
})

# Every chronic absence cell of the two held 2024-25 databases: rates and counts
# by student group, and rates by grade, for every school, district and the state.
groups_2025 <- c(
  "All Students" = "total", "White" = "white",
  "Black or African American" = "black", "Hispanic/Latino" = "hispanic",
  "Asian, Native Hawaiian, or Pacific Islander" =
    "asian, native hawaiian, or pacific islander",
  "American Indian or Alaska Native" = "native_american",
  "Two or More Races" = "multiracial", "Female" = "female", "Male" = "male",
  "Non-Binary/Undesignated Gender" = "non-binary/undesignated gender",
  "Economically Disadvantaged Students" = "econ_disadv",
  "Students with Disabilities" = "special_ed", "Multilingual Learners" = "lep",
  "Students Experiencing Homelessness" = "students experiencing homelessness",
  "Students in Foster Care" = "students in foster care",
  "Military-Connected Students" = "military-connected students",
  "Migrant Students" = "migrant students"
)

# The printed columns end in _School or _District.
column_2025 <- function(x, stem, level) {
  x[[paste0(stem, if (level == "school") "_School" else "_District")]]
}

compare_2025 <- function(level) {
  path <- printed_file(resolve_source_url("spr", 2025L, level = level))
  x <- printed_absence(path, "ChronicAbsenteeismStudentGroup", 3L)
  stopifnot(all(x$StudentGroup %in% names(groups_2025)))
  printed <- data.frame(
    end_year = 2025, county_id = x$CountyCode, district_id = x$DistrictCode,
    subgroup = unname(groups_2025[x$StudentGroup]),
    chronically_absent_rate = printed_rate(column_2025(x, "ChronicAbsenteeismRate", level)),
    chronically_absent_count = printed_count(column_2025(x, "StudentsChronicallyAbsent", level)),
    is_state = x$CountyCode == "State"
  )
  if (level == "school") printed$school_id <- x$SchoolCode
  served <- fetch_absence(2025, level = level, use_cache = FALSE)
  expect_printed(served, printed, paste("2025 by group", level))
  expect_false(any(served$zero_rate_withheld | served$zero_rate_unreported))

  y <- printed_absence(path, "ChronicAbsenteeismGrade", 3L)
  rate <- printed_rate(column_2025(y, "ChronicAbsenteeismRate", level))
  state <- y$CountyCode == "State"
  rate[state] <- printed_rate(y$ChronicAbsenteeismRate_State[state])
  by_grade <- data.frame(
    end_year = 2025, county_id = y$CountyCode, district_id = y$DistrictCode,
    # Other years print "5", not "Grade 5".
    grade_level = substring(y$Grade, 7L), chronically_absent_rate = rate,
    is_state = state
  )
  if (level == "school") by_grade$school_id <- y$SchoolCode
  served_grade <- fetch_absence(2025, level = level, type = "by_grade", use_cache = FALSE)
  expect_printed(served_grade, by_grade, paste("2025 by grade", level))
  expect_setequal(served_grade$grade_level, c("PK", "KG", as.character(1:12)))

  # Six bands of days absent, in the printed order. Served as printed text.
  z <- printed_absence(path, "DaysAbsent", 3L)
  bands <- c("absent_0_pctdays", "absent_0_1_to_6_9_pctdays",
             "absent_7_0_to_9_9_pctdays", "absent_10_0_to_12_9_pctdays",
             "absent_13_0_to_19_9_pctdays", "absent_20_pctplusdays")
  first <- which(names(z) == "SchoolYear")
  days <- data.frame(end_year = 2025, county_id = z$CountyCode, district_id = z$DistrictCode)
  for (i in seq_along(bands)) days[[bands[i]]] <- printed_rate(z[[first + i]])
  served_days <- as.data.frame(fetch_absence(2025, level = level, type = "days_absent",
                                             use_cache = FALSE))
  served_days[bands] <- lapply(served_days[bands], printed_rate)
  expect_printed(served_days, days, paste("2025 days absent", level))
  list(served = served, printed = printed, grades = nrow(served_grade))
}

test_that("2025 district and state absence equals the printed cells", {
  local_nj_offline_transport()
  local_held_files()
  x <- compare_2025("district")
  expect_equal(c(nrow(x$served), sum(x$served$is_state), x$grades), c(11033L, 17L, 6816L))
  # Statewide row, All Students: 186,998 students, 14.4%.
  state <- x$served[x$served$is_state & x$served$subgroup == "total", ]
  expect_equal(c(state$chronically_absent_count, state$chronically_absent_rate), c(186998, 14.4))

  # One wrong rate, one lost row or two swapped groups at the last district fails.
  row <- utils::tail(which(x$served$is_district & !is.na(x$served$chronically_absent_rate)), 1L)
  planted <- x$served
  planted$chronically_absent_rate[row] <- planted$chronically_absent_rate[row] + 1
  expect_match(printed_differences(planted, x$printed), "chronically_absent_rate: 1 cells")
  expect_length(printed_differences(x$served[-row, ], x$printed), 1L)
  planted <- x$served
  planted$subgroup[row - 0:1] <- x$served$subgroup[row - 1:0]
  expect_match(printed_differences(planted, x$printed), "subgroup: 2 cells")
})

test_that("2025 school absence equals the printed cells", {
  local_nj_offline_transport()
  local_held_files()
  x <- compare_2025("school")
  expect_equal(c(nrow(x$served), x$grades), c(40103L, 12832L))
  expect_true(all(x$served$is_school))
})

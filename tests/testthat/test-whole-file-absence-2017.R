# Every chronic absence cell of the two held 2016-17 databases, by student group
# and by grade. The eight schools listed here print 96 to 100 percent of their
# students with "0 Absences" in the DaysAbsent sheet.
unreported <- c("05 0475 050", "13 3570 003", "31 4010 060", "31 4010 150",
                "31 4010 301", "80 6090 977", "80 6091 974", "80 6320 920")
groups_2017 <- c(
  "Schoolwide" = "total", "Districtwide" = "total", "Statewide" = "total",
  "WHite" = "white",
  "Black or African American" = "black", "Hispanic" = "hispanic",
  "Asian, Native Hawaiian, or PacificIslander" =
    "asian, native hawaiian, or pacificislander",
  "American Indian or Alaska Native" = "native_american",
  "Two or More Races" = "multiracial",
  "Economically Disadvantaged Students" = "econ_disadv",
  "English Learners" = "lep", "Students with Disabilities" = "special_ed"
)
url_2017 <- function(level) resolve_source_url("spr", 2017L, level = level)

test_that("2017 rates by student group equal the printed cells", {
  local_nj_offline_transport()
  local_held_files()
  for (level in c("school", "district")) {
    x <- printed_absence(printed_file(url_2017(level)), "ChronicAbsenteeism", 0L)
    school <- level == "school"
    rate <- printed_rate(x[[if (school) "SchoolPercent" else "Percent"]])
    entity <- if (school) paste(x$CountyCode, x$DistrictCode, x$SchoolCode) else
      paste(x$CountyCode, x$DistrictCode)
    withheld <- school & x$Target == "**" & rate %in% 0
    # A zero is attendance not reported at the schools above and, in the
    # district file, at the three single-school charter districts among them.
    missing <- !withheld & rate %in% 0 &
      entity %in% if (school) unreported else c("80 6090", "80 6091", "80 6320")
    expect_equal(sum(missing), if (school) 26L else 19L)
    expect_equal(sum(withheld), if (school) 6539L else 0L)
    printed <- data.frame(
      end_year = 2017, county_id = x$CountyCode, district_id = x$DistrictCode,
      subgroup = unname(groups_2017[x$StudentGroup]),
      chronically_absent_rate = ifelse(withheld | missing, NA, rate),
      zero_rate_withheld = withheld, zero_rate_unreported = missing
    )
    served <- fetch_absence(2017, level = level, use_cache = FALSE)
    expect_printed(served, printed, paste("2017", level))
    # Printed zeros without that evidence stay zero.
    expect_equal(sum(served$chronically_absent_rate %in% 0),
                 if (school) 637L - 26L else 952L - 19L)
  }
})

test_that("2017 rates by grade equal the printed cells", {
  local_nj_offline_transport()
  local_held_files()
  for (level in c("school", "district")) {
    x <- printed_absence(printed_file(url_2017(level)), "ChronicAbsByGrade", 0L)
    school <- level == "school"
    entity <- if (school) paste(x$CountyCode, x$DistrictCode, x$SchoolCode) else
      paste(x$CountyCode, x$DistrictCode)
    rate <- printed_rate(x$SchoolPercent)
    missing <- rate %in% 0 &
      entity %in% if (school) unreported else c("80 6090", "80 6091", "80 6320")
    expect_equal(sum(missing), if (school) 35L else 15L)
    printed <- data.frame(
      end_year = 2017, county_id = x$CountyCode, district_id = x$DistrictCode,
      grade_level = x$Grade, chronically_absent_rate = ifelse(missing, NA, rate),
      zero_rate_unreported = missing
    )
    served <- fetch_absence(2017, level = level, type = "by_grade", use_cache = FALSE)
    if (!school) {
      state <- served[served$is_state, ]
      expect_equal(nrow(state), 14L)
      statewide <- unique(x[c("Grade", "StatePercent")])
      expect_equal(state$chronically_absent_rate[match(statewide$Grade, state$grade_level)],
                   as.numeric(statewide$StatePercent))
      served <- served[!served$is_state, ]
    }
    expect_equal(nrow(served), if (school) 12947L else 6683L)
    expect_printed(served, printed, paste("2017 by grade", level))
  }
})

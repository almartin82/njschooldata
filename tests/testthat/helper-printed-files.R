# Definitions only. Readers for the held publisher files that share no code with
# the package's parsers, and one comparison used by the whole-file tests.

# A verified copy of the file held for a publisher URL. Never downloads.
printed_file <- function(url, .local_envir = parent.frame()) {
  artifact <- .nj_release_documents()$by_url[[url]]
  if (is.null(artifact)) stop("No held file for ", url)
  copy <- withr::local_tempfile(
    fileext = paste0(".", tools::file_ext(url)), .local_envir = .local_envir
  )
  .nj_release_materialize(artifact, copy, offline = TRUE)
  copy
}

# Serve held files from the store. Pair with local_nj_offline_transport().
local_held_files <- function(.env = parent.frame()) {
  withr::local_options(njschooldata.release_sources = TRUE, .local_envir = .env)
  withr::local_envvar(NJSCHOOLDATA_OFFLINE = "true", .local_envir = .env)
}

printed_cells <- function(path, sheet, header_row) {
  x <- suppressMessages(readxl::read_excel(
    path, sheet = sheet, skip = header_row, col_names = FALSE,
    col_types = "text", na = character()
  ))
  x <- as.data.frame(x)
  # Keep rows that carry an entity code and more than an end marker.
  x[!is.na(x[[1L]]) & !grepl("^(end of|\\*)", x[[1L]], ignore.case = TRUE), ]
}

# Printed text to a number. Anything that is not a plain number is missing.
printed_number <- function(x) {
  x <- trimws(x)
  x[!grepl("^[0-9]*[.]?[0-9]+([eE]-?[0-9]+)?$", x)] <- NA_character_
  as.numeric(x)
}

# Every difference between served rows and printed rows, in the same order.
# Zero-length when they agree cell for cell.
printed_differences <- function(served, printed) {
  if (nrow(served) != nrow(printed)) {
    return(paste("rows:", nrow(served), "served,", nrow(printed), "printed"))
  }
  out <- character()
  for (column in names(printed)) {
    a <- served[[column]]
    b <- printed[[column]]
    if (is.null(a)) {
      out <- c(out, paste("no column", column))
      next
    }
    same <- if (is.numeric(b)) abs(as.numeric(a) - b) < 1e-8 else as.character(a) == as.character(b)
    bad <- which(is.na(a) != is.na(b) | (!is.na(same) & !same))
    if (length(bad)) {
      out <- c(out, paste0(column, ": ", length(bad), " cells differ, first at row ", bad[1L]))
    }
  }
  out
}

expect_printed <- function(served, printed, info) {
  differences <- printed_differences(served, printed)
  testthat::expect(length(differences) == 0L,
                   paste(c(info, differences), collapse = "\n  "))
}

# The fixed-width NJASK, GEPA and HSPA files. `blocks` lists the student groups in
# printed order, each with its subjects and fields; counts take six bytes,
# percents and means four, from byte `start`.
printed_fixed_width <- function(path, start, blocks) {
  lines <- readLines(path, encoding = "latin1", warn = FALSE)
  lines <- lines[nchar(lines, "bytes") > 100L]
  field <- function(from, width) trimws(substr(lines, from, from + width - 1L))
  number <- function(from, width, scale = 1) printed_number(field(from, width)) / scale
  id <- function(from, width) field(from, width)
  school <- id(7, 3)
  school[school %in% c("", "000")] <- NA_character_
  numeric_county <- grepl("^[0-9]{2}$", id(1, 2))
  entity <- data.frame(
    county_code = id(1, 2), district_code = id(3, 4), school_code = school,
    special_needs = ifelse(id(162, 1) == "Y", "Y", NA_character_),
    is_state = id(1, 2) == "ST",
    is_district = numeric_county & is.na(school),
    is_school = numeric_county & !is.na(school)
  )
  at <- start
  out <- list()
  for (block in blocks) {
    shared <- NULL
    if (isTRUE(block$shared_enrolled)) {
      shared <- number(at, 6)
      at <- at + 6L
    }
    for (subject in block$subjects) {
      cells <- list()
      for (name in block$fields) {
        percent <- name %in% c("partially_proficient", "proficient",
                               "advanced_proficient", "scale_score_mean")
        cells[[name]] <- if (percent) number(at, 4, 10) else number(at, 6)
        at <- at + if (percent) 4L else 6L
      }
      if (!is.null(shared)) cells$number_enrolled <- shared
      out[[length(out) + 1L]] <- cbind(
        entity, subgroup = block$group, test_name = subject, as.data.frame(cells)
      )
    }
  }
  dplyr::bind_rows(out)
}

# Spring 2026 NJSLA and NJGPA. The group names are typed here, not taken from
# the package, so a swapped or renamed label fails.
groups_2026 <- c(
  "All Students" = "total_population", "White" = "white",
  "African American" = "black", "Asian" = "asian",
  "American Indian" = "american_indian", "Hispanic" = "hispanic",
  "Pacific Islander" = "pacific_islander", "Multi-Racial" = "other",
  "Declined-To-Report" = "DECLINED-TO-REPORT",
  "Male" = "male", "Female" = "female",
  "Non-Binary/Undesignated" = "nonbinary_undesignated",
  "Multilingual Learners" = "lep_current_former",
  "Multilingual Learner (Ml)- No" = "MULTILINGUAL LEARNER (ML)- NO",
  "Multilingual Learner (Ml)- Yes" = "MULTILINGUAL LEARNER (ML)- YES",
  "Current - Njml" = "lep_current", "Former - Njml" = "lep_former",
  "Students With Disabilities" = "special_education",
  "Iep - Yes" = "IEP - YES", "Iep - No" = "IEP - NO", "504" = "504",
  "Economically Disadvantaged" = "ed", "Non-Econ. Disadvantaged" = "non_ed",
  "SE Accommodation" = "sped_accomodations",
  "Grade - Other" = "grade_other", "Grade - 06" = "grade_06",
  "Grade - 07" = "grade_07", "Grade - 08" = "grade_08",
  "Grade - 09" = "grade_09", "Grade - 10" = "grade_10",
  "Grade - 11" = "grade_11", "Grade - 12" = "grade_12"
)

printed_2026 <- function(url, header_row, levels, .local_envir = parent.frame()) {
  x <- printed_cells(printed_file(url, .local_envir), 1L, header_row)
  state <- tolower(x[[1L]]) == "state"
  school <- !state & !is.na(x[[5L]])
  labels <- trimws(x[[8L]])
  stopifnot(all(labels %in% names(groups_2026)))
  out <- data.frame(
    testing_year = 2026,
    county_id = ifelse(state, "99", x[[1L]]),
    district_id = ifelse(state, "9999", x[[3L]]),
    school_id = ifelse(state, "999", x[[5L]]),
    school_name = x[[6L]],
    subgroup = unname(groups_2026[labels]),
    number_enrolled = printed_number(x[[9L]]),
    number_not_tested = printed_number(x[[10L]]),
    number_of_valid_scale_scores = printed_number(x[[11L]]),
    scale_score_mean = printed_number(x[[12L]]),
    is_state = state, is_district = !state & !school, is_school = school
  )
  for (level in seq_len(levels)) {
    out[[paste0("pct_l", level)]] <- printed_number(x[[12L + level]])
  }
  out
}

# Compare fetched and printed rows for each file; return rows and tested
# students by level, as printed.
expect_2026_files <- function(files) {
  local_held_files()
  base <- "https://www.nj.gov/education/assessment/results/reports/2526/"
  all <- list()
  for (i in seq_len(nrow(files))) {
    f <- files[i, ]
    gp <- f$grade == "GP"
    grade <- if (grepl("^[0-9]+$", f$grade)) as.integer(f$grade) else f$grade
    served <- suppressWarnings(
      if (gp) fetch_njgpa(2026, f$subject, tidy = TRUE) else
        fetch_parcc(2026, grade, f$subject, tidy = TRUE)
    )
    printed <- printed_2026(
      paste0(base, f$file, "_DATA_2025_26.xlsx"), if (gp) 4L else 3L,
      if (gp) 2L else if (f$subject == "science") 4L else 5L
    )
    expect_printed(served, printed, f$file)
    all[[i]] <- as.data.frame(served)[c("is_state", "is_district", "is_school",
                                        "number_of_valid_scale_scores")]
  }
  all <- dplyr::bind_rows(all)
  vapply(c(state = "is_state", district = "is_district", school = "is_school"), function(level) {
    c(rows = sum(all[[level]]),
      tested = sum(all$number_of_valid_scale_scores[all[[level]]], na.rm = TRUE))
  }, numeric(2))
}

# Chronic absence sheets of the School Performance Reports databases, by header.
printed_absence <- function(path, sheet, skip) {
  x <- as.data.frame(suppressMessages(readxl::read_excel(
    path, sheet = sheet, skip = skip, col_types = "text", na = character()
  )))
  x[!is.na(x[[1L]]) & !grepl("^end of", x[[1L]], ignore.case = TRUE), ]
}

# A printed rate: a number, with or without a percent sign. Masks are missing.
printed_rate <- function(x) printed_number(sub("%$", "", trimws(x)))

# A printed count: "2,179", "2,179 students" or "2179". Masks are missing.
printed_count <- function(x) printed_number(gsub(",", "", sub(" students?$", "", trimws(x))))

# Serve one cut of a file the package reads from its public address. The cuts in
# fixtures/printed-slices keep the publisher's sheets, headings and cells;
# provenance.json lists the rows kept and the SHA-256 of the full file. Only the
# address of the recorded edition answers, so asking for another year stops.
local_printed_slice <- function(artifact_id, .env = parent.frame()) {
  folder <- testthat::test_path("fixtures", "printed-slices")
  cuts <- jsonlite::read_json(file.path(folder, "provenance.json"))
  cut <- Filter(function(x) identical(x$artifact_id, artifact_id), cuts)[[1L]]
  fixture <- file.path(folder, cut$fixture)
  recorded <- .publisher_sources()
  recorded <- recorded[recorded$artifact_id == artifact_id, ]
  testthat::expect_identical(cut$source_url, recorded$url)
  testthat::expect_identical(cut$source_sha256, recorded$sha256)
  testthat::expect_identical(digest::digest(file = fixture, algo = "sha256"),
                             cut$fixture_sha256)
  serve <- function(url, source_type, ...) {
    if (!identical(url, cut$source_url)) stop("Not the ", artifact_id, " file: ", url)
    copy <- tempfile(fileext = paste0(".", source_type))
    file.copy(fixture, copy)
    out <- new_source_result(data = copy, source_status = "actual", source_url = url,
                             retrieved_at = Sys.time(), digest = cut$source_sha256)
    out$ownership <- "temporary"
    out$release <- function() unlink(copy)
    out
  }
  testthat::local_mocked_bindings(.publisher_source = serve,
                                  .package = "njschooldata", .env = .env)
  invisible(cut)
}

# The printed six-year rows of the 2024-25 database, at "school" or "district"
# level. Each measure has a column per level: school, district and state in the
# school file, district and state in the district file. District rows repeat the
# state rate beside their own; only the state rows are served from it.
printed_six_year_2025 <- function(level, .local_envir = parent.frame()) {
  school <- level == "school"
  path <- printed_file(resolve_source_url("grate_6yr", 2025L, level = level), .local_envir)
  x <- printed_cells(path, "GraduationCohortProfile", 4L)
  x <- x[x[[if (school) 8L else 6L]] == "6-Year", ]
  groups <- c(
    "All Students" = "total population", "White" = "white",
    "Black or African American" = "black", "Hispanic/Latino" = "hispanic",
    "Asian, Native Hawaiian, or Pacific Islander" = "asian",
    "American Indian Or Alaska Native" = "american indian",
    "Two or More Races" = "multiracial", "Female" = "female", "Male" = "male",
    "Non-Binary/undesignated gender" = "non-binary/undesignated gender",
    "Economically disadvantaged students" = "economically disadvantaged",
    "Students with disabilities" = "students with disabilities",
    "Multilingual learners" = "limited english proficiency",
    "Students experiencing homelessness" = "students experiencing homelessness",
    "Students in foster care" = "students in foster care",
    "Military-connected students" = "military-connected students",
    "Migrant students" = "migrant students"
  )
  labels <- x[[if (school) 9L else 7L]]
  testthat::expect_setequal(unique(labels), names(groups))
  state <- x[[1L]] == "State"
  rate <- function(measure) {
    if (school) return(printed_rate(x[[7L + 3L * measure]]))
    printed_rate(ifelse(state, x[[7L + 2L * measure]], x[[6L + 2L * measure]]))
  }
  data.frame(
    end_year = 2025, county_id = ifelse(state, "99", x[[1L]]),
    district_id = ifelse(state, "9999", x[[3L]]),
    school_id = if (school) x[[5L]] else "999", subgroup = unname(groups[labels]),
    grad_rate_6yr = rate(1L), continuing_rate = rate(2L),
    non_continuing_rate = rate(3L), persistence_rate = rate(4L),
    is_state = state, is_district = !state & !school, is_school = school
  )
}

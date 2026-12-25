# ==============================================================================
# Statewide tests before 2004: ESPA, GEPA, HSPA and HSPT
# ==============================================================================
#
# Fixed-width state summary files, one line per DFG group, district and school.
# Field positions are from the record description published beside each file.
# NJDOE has taken these files down; the originals come from Internet Archive
# captures of the department's site.

.nj_early_assessments <- function() {
  root <- "http://www.state.nj.us/education/schools/achievement/"
  file <- function(test, end_year, grade, path, member, enrolled, width, science) {
    data.frame(test = test, end_year = end_year, grade = grade,
               url = paste0(root, path, "#", member), enrolled = enrolled,
               width = width, science = science)
  }
  rbind(
    file("ESPA", 1999L, 4L, "2000/espa.zip", "DFGFILE99b.txt", FALSE, 88L, TRUE),
    file("ESPA", 2000L, 4L, "2001/espa.zip", "espa.txt", FALSE, 88L, TRUE),
    file("ESPA", 2001L, 4L, "2002/espa.zip", "ESPA2001.TXT", FALSE, 88L, TRUE),
    # Science was not given in the 2002 ESPA and HSPA; its positions are blank.
    file("ESPA", 2002L, 4L, "2003/espa.zip", "2002-ESPA-State-Summary.txt", TRUE, 90L, FALSE),
    file("GEPA", 2000L, 8L, "2001/gepa.zip", "gepa.txt", FALSE, 88L, TRUE),
    file("GEPA", 2001L, 8L, "2002/gepa.zip", "GEPA2001.TXT", FALSE, 88L, TRUE),
    file("GEPA", 2002L, 8L, "2003/gepa.zip", "GEPA2002.TXT", TRUE, 94L, TRUE),
    file("HSPA", 2002L, 11L, "2003/hspa.zip", "HSPA2002.txt", TRUE, 94L, FALSE)
  )
}

.nj_hspt_files <- function() {
  root <- "http://www.state.nj.us/education/schools/achievement/"
  data.frame(end_year = 2000:2001,
             url = paste0(root, c("2001/hspt.zip#hspt.txt",
                                  "2002/hspt.zip#HSPTFALL2000.TXT")))
}

# These files are held by the package and verified by length and SHA-256. The
# ordinary text check is skipped because the HSPT files contain NUL bytes.
.nj_early_lines <- function(url) {
  artifact <- .nj_release_lookup(url)
  if (is.null(artifact)) stop("Source file is not registered: ", url, call. = FALSE)
  path <- tempfile("njschooldata-early-", fileext = ".txt")
  on.exit(unlink(path), add = TRUE)
  .nj_release_materialize(artifact, path)
  result <- new_source_result(
    data = path, source_status = "actual", source_url = url,
    retrieved_at = as.POSIXct(artifact$publisher_identity$retrieved_at,
                              format = "%Y-%m-%dT%H:%M:%OSZ", tz = "UTC"),
    digest = artifact$sha256
  )
  list(lines = .nj_early_split(path), result = result)
}

# The HSPT files hold a NUL before the code, and state lines fill the DFG
# field with 0xFF. Both are filler, read as spaces so positions hold.
.nj_early_split <- function(path) {
  bytes <- readBin(path, "raw", file.info(path)$size)
  bytes[bytes %in% as.raw(c(0x00, 0xff, 0x1a))] <- as.raw(0x20)
  lines <- strsplit(rawToChar(bytes), "\r?\n", useBytes = TRUE)[[1L]]
  Encoding(lines) <- "latin1"
  lines[nzchar(trimws(lines))]
}

.nj_early_field <- function(lines, start, width) {
  trimws(substr(lines, start, start + width - 1L))
}

.nj_early_number <- function(x) {
  x[!grepl("^[0-9]+([.][0-9]+)?$", x)] <- NA_character_
  as.numeric(x)
}

# Identity columns named as in fetch_old_nj_assess(tidy = TRUE).
.nj_early_ids <- function(lines, code_start) {
  code <- .nj_early_field(lines, code_start, 9L)
  dfg <- .nj_early_field(lines, 1L, 2L)
  county <- .nj_early_field(lines, 3L, 10L)
  if (!all(grepl("^[0-9]{9}$", code))) {
    stop("A state summary line has no county-district-school code.", call. = FALSE)
  }
  # Combined lines carry 990000000, or zeros on the 2002 HSPA DFG lines.
  total <- code %in% c("990000000", "000000000")
  # Total lines print a DFG letter, or in 2002 SPECIAL, NONSPEC or STATEWIDE.
  label <- toupper(gsub("[^A-Za-z]", "", county))
  aggregate <- ifelse(nzchar(dfg), dfg,
                      ifelse(grepl("^NONSPEC", label), "NS",
                             ifelse(grepl("^SPECIAL", label), "SN", "ST")))
  out <- data.frame(
    county_code = ifelse(total, aggregate, substr(code, 1L, 2L)),
    district_code = ifelse(total, NA_character_, substr(code, 3L, 6L)),
    school_code = ifelse(total | substr(code, 7L, 9L) == "000",
                         NA_character_, substr(code, 7L, 9L)),
    district_name = .nj_early_field(lines, 13L, 25L),
    school_name = .nj_early_field(lines, 38L, 25L),
    dfg = dfg, stringsAsFactors = FALSE
  )
  blank <- c("district_name", "school_name", "dfg")
  out[blank] <- lapply(out[blank], function(x) ifelse(nzchar(x), x, NA_character_))
  if (any(is.na(out$school_code) & !is.na(out$school_name))) {
    stop("A named school has a district code.", call. = FALSE)
  }
  out
}

# These files put charter schools in DFG "R" or county 80, or both. The HSPT
# files have no DFG "R", so only county 80 is evidence there.
.nj_early_flags <- function(df, dfg_marks_charters) {
  df <- assign_legacy_assess_flags(df)
  entity <- df$is_district | df$is_school
  county <- df$county_code[entity] == "80"
  df$is_charter[entity] <- if (dfg_marks_charters) {
    county | df$dfg[entity] %in% "R"
  } else ifelse(county, TRUE, NA)
  df
}

.parse_early_assessment <- function(lines, file) {
  ids <- .nj_early_ids(lines, 63L + 4L * file$width)
  groups <- c("general_education", "special_education", "lep_current", "total_population")
  subjects <- c("language_arts", "mathematics", if (file$science) "science")
  rows <- list()
  for (g in seq_along(groups)) {
    start <- 63L + (g - 1L) * file$width
    enrolled <- if (file$enrolled) .nj_early_field(lines, start, 6L) else NA_character_
    if (file$enrolled) start <- start + 6L
    for (s in seq_along(subjects)) {
      at <- start + (s - 1L) * 26L
      cell <- function(offset, width) .nj_early_field(lines, at + offset, width)
      tested <- cell(0L, 6L)
      rows[[length(rows) + 1L]] <- data.frame(
        assess_name = file$test, testing_year = file$end_year, grade = file$grade,
        ids, subgroup = groups[g], test_name = subjects[s],
        number_enrolled = .nj_early_number(rep_len(enrolled, length(lines))),
        number_valid_scale_scores = .nj_early_number(tested),
        partially_proficient = .nj_early_number(cell(11L, 5L)),
        proficient = .nj_early_number(cell(16L, 5L)),
        advanced_proficient = .nj_early_number(cell(21L, 5L)),
        scale_score_mean = .nj_early_number(cell(6L, 5L)),
        suppressed = startsWith(tested, "*") | startsWith(cell(6L, 5L), "*"),
        printed = nzchar(tested),
        stringsAsFactors = FALSE
      )
    }
  }
  out <- dplyr::bind_rows(rows)
  # The 1999-2001 files leave the total-students block empty on school lines.
  out <- out[out$printed, names(out) != "printed"]
  # A group with nobody tested prints 000000 and leaves its scores empty, or
  # fills them with zeros; there is no score to report.
  none <- !is.na(out$number_valid_scale_scores) & out$number_valid_scale_scores == 0
  scores <- c("partially_proficient", "proficient", "advanced_proficient", "scale_score_mean")
  out[none, scores] <- NA_real_
  out
}

#' Statewide tests before 2004 (ESPA, GEPA and HSPA)
#'
#' School, district, District Factor Group and state results for the Elementary
#' School Proficiency Assessment (grade 4, 1999 to 2002), the Grade Eight
#' Proficiency Assessment (2000 to 2002) and the first High School Proficiency
#' Assessment (grade 11, 2002). These tests preceded the files read by
#' [fetch_old_nj_assess()], which start in 2004. [fetch_hspt()] has the older
#' High School Proficiency Test.
#'
#' @param end_year School-year end year of the test. Spring 2001 is `2001`.
#' @param test One of `"ESPA"`, `"GEPA"` or `"HSPA"`.
#'
#' @return A data frame with one row per entity, student group and subject.
#'   Column names follow `fetch_old_nj_assess(tidy = TRUE)`. `subgroup` is one
#'   of `general_education`, `special_education`, `lep_current` and
#'   `total_population`; the files print no race or gender results. Levels are
#'   percents. `suppressed` marks results printed `*`: ten or fewer students
#'   tested (including none before 2002), or a larger group hidden to protect one. School rows for `total_population` are printed
#'   from 2002 only. Science was not tested in 2002, except in GEPA.
#'   `county_code` holds the DFG letter on DFG rows, `"ST"` on the
#'   state row and, in 2002, `"SN"` and `"NS"` for special-needs and other
#'   districts together.
#' @export
#'
#' @examples
#' \dontrun{
#' espa <- fetch_early_assessment(2001, "ESPA")
#'
#' espa %>%
#'   dplyr::filter(is_state, subgroup == "total_population")
#'
#' # Grade 8 results over three years
#' purrr::map_dfr(2000:2002, fetch_early_assessment, test = "GEPA")
#' }
fetch_early_assessment <- function(end_year, test) {
  files <- .nj_early_assessments()
  test <- match.arg(toupper(test), unique(files$test))
  file <- files[files$test == test & files$end_year %in% end_year, , drop = FALSE]
  if (length(end_year) != 1L || nrow(file) != 1L) {
    stop(test, " results are available for end_year ",
         paste(files$end_year[files$test == test], collapse = ", "), ".", call. = FALSE)
  }
  source <- .nj_early_lines(file$url)
  out <- .nj_early_flags(.parse_early_assessment(source$lines, file), TRUE)
  attach_source_results(
    out, source_result_record(source$result, "early_assessment", end_year, test)
  )
}

#' High School Proficiency Test (HSPT), grade 11
#'
#' Reading, mathematics and writing results for the fall grade 11 HSPT, by
#' school, district, District Factor Group and state. Results cover general
#' education students only: NJDOE left out special education and limited English
#' proficient students. The HSPT was replaced by the HSPA in 2002 and reports a
#' percent passing, not proficiency levels, so the two do not form one series.
#'
#' @param end_year School-year end year of the fall test: `2000` is the October
#'   1999 test and `2001` the October 2000 test. `1999` returns the October 1998
#'   figures printed for comparison in the 1999 file, which have no enrollment.
#'
#' @return A data frame with one row per entity and section. `test_name` is
#'   `reading`, `mathematics`, `writing` or `total` (all sections).
#'   `number_passing` is printed for `total` only and `scale_score_mean` for the
#'   three sections only. `number_tested` for a single section is missing for
#'   `1999`. A cell printed `*` or `**` is missing.
#' @export
#'
#' @examples
#' \dontrun{
#' hspt <- fetch_hspt(2001)
#'
#' hspt %>%
#'   dplyr::filter(is_state, test_name == "total")
#'
#' purrr::map_dfr(1999:2001, fetch_hspt)
#' }
fetch_hspt <- function(end_year) {
  if (length(end_year) != 1L || !end_year %in% 1999:2001) {
    stop("HSPT results are available for end_year 1999, 2000, 2001.", call. = FALSE)
  }
  files <- .nj_hspt_files()
  prior <- end_year == 1999
  source <- .nj_early_lines(files$url[files$end_year == max(end_year, 2000)])
  out <- .nj_early_flags(.parse_hspt(source$lines, as.integer(end_year), prior), FALSE)
  attach_source_results(
    out, source_result_record(source$result, "early_assessment", end_year, "HSPT")
  )
}

.parse_hspt <- function(lines, end_year, prior = FALSE) {
  ids <- .nj_early_ids(lines, 176L)
  number <- function(start, width = 5L) .nj_early_number(.nj_early_field(lines, start, width))
  missing <- rep(NA_real_, length(lines))
  shift <- if (prior) 5L else 0L
  sections <- c(reading = 69L, mathematics = 94L, writing = 119L)
  rows <- lapply(names(sections), function(name) {
    at <- sections[[name]]
    data.frame(assess_name = "HSPT", testing_year = end_year, grade = 11L, ids,
               subgroup = "general_education", test_name = name,
               number_enrolled = if (prior) missing else number(63L, 6L),
               number_tested = if (prior) missing else number(at),
               number_passing = missing,
               percent_passing = number(at + 5L + shift),
               scale_score_mean = number(at + 15L + shift))
  })
  at <- if (prior) 159L else 144L
  total <- data.frame(assess_name = "HSPT", testing_year = end_year, grade = 11L, ids,
                      subgroup = "general_education", test_name = "total",
                      number_enrolled = if (prior) missing else number(63L, 6L),
                      number_tested = number(at), number_passing = number(at + 5L),
                      percent_passing = number(at + 10L), scale_score_mean = missing)
  dplyr::bind_rows(c(rows, list(total)))
}

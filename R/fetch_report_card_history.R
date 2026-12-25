# ==============================================================================
# School Report Cards, 2002-03 to 2010-11
# ==============================================================================
#
# The New Jersey School Report Card databases came before the Performance
# Reports. NJDOE has removed them; they are read from Internet Archive captures
# and checked by SHA-256. Each workbook repeats earlier years. A year is taken
# from its own workbook, and years before the first one from the 2003 workbook.

.nj_rc_history_years <- 2003:2011
.nj_attendance_years <- 2002:2011
.nj_rc_grad_years <- 2001:2010
.nj_rc_dropout_years <- 2002:2011
.nj_rc_assessment_years <- 2002:2003

.nj_rc_history_book <- function(end_year) max(end_year, min(.nj_rc_history_years))

.nj_rc_history_url <- function(end_year) {
  .publisher_source_url(paste0("report-card-", .nj_rc_history_book(end_year)))
}

# One table as text, limited to the requested school year, with lower-case
# column names, standard identifiers and names from the header sheet.
.nj_rc_history_sheet <- function(end_year, table) {
  url <- .nj_rc_history_url(end_year)
  type <- if (grepl("[.]zip$", url, ignore.case = TRUE)) "zip" else "xls"
  result <- download_source(url, source_type = type, timeout = 900)
  source <- source_result_data(result)
  on.exit(.release_source_result(result), add = TRUE)
  path <- tempfile("njschooldata-report-card-", fileext = ".xls")
  on.exit(unlink(path), add = TRUE)
  if (type == "zip") {
    member <- utils::unzip(source, list = TRUE)$Name
    member <- member[grepl("[.]xls$", member, ignore.case = TRUE)]
    if (length(member) != 1L) stop("Report card archive has no single workbook.", call. = FALSE)
    unpacked <- tempfile("njschooldata-report-card-")
    on.exit(unlink(unpacked, recursive = TRUE), add = TRUE)
    source <- utils::unzip(source, files = member, exdir = unpacked, junkpaths = TRUE)
  }
  if (!file.copy(source, path)) stop("Cannot read the report card workbook.", call. = FALSE)

  squash <- function(x) gsub("[^a-z0-9]", "", tolower(x))
  sheets <- readxl::excel_sheets(path)
  key <- sub("^sheader$", "schheader", squash(sheets))
  read <- function(name) {
    at <- which(key == name)
    if (length(at) != 1L) {
      stop("The ", .nj_rc_history_book(end_year), " report card has no single '",
           name, "' table.", call. = FALSE)
    }
    x <- as.data.frame(readxl::read_excel(path, sheet = at, col_types = "text",
                                          .name_repair = "minimal"))
    names(x) <- gsub("[^a-z0-9]+", "_", tolower(trimws(names(x))))
    names(x) <- sub("^dis_name$", "dist_name", names(x))
    x <- x[nzchar(names(x))]
    names(x)[match(c("co_code", "dist_code", "sch_code"), names(x))] <-
      c("county_id", "district_id", "school_id")
    x
  }

  ids <- c("county_id", "district_id", "school_id")
  header <- unique(read("schheader")[c(ids, "co_name", "dist_name", "sch_name")])
  header <- header[!is.na(header$school_id), ]
  if (anyDuplicated(header[ids])) {
    stop("The report card header repeats a school code.", call. = FALSE)
  }
  names(header)[4:6] <- c("county_name", "district_name", "school_name")
  df <- read(table)
  label <- sprintf("%02d%02d", (end_year - 1L) %% 100L, end_year %% 100L)
  if (!label %in% df$year) {
    stop("The '", table, "' table has no rows for ", end_year, ".", call. = FALSE)
  }
  df <- df[df$year %in% label, , drop = FALSE]
  if (!all(df$level %in% c("S", "D", "T", "F"))) {
    stop("Unrecognized level in the '", table, "' table.", call. = FALSE)
  }
  df <- dplyr::left_join(df, header, by = ids)
  # District lines have no header entry of their own.
  districts <- unique(header[c("county_id", "district_id", "county_name", "district_name")])
  districts <- districts[!duplicated(districts[c("county_id", "district_id")]), ]
  at <- match(paste(df$county_id, df$district_id),
              paste(districts$county_id, districts$district_id))
  whole <- df$level == "D"
  df$county_name[whole] <- districts$county_name[at[whole]]
  df$district_name[whole] <- districts$district_name[at[whole]]
  df$school_name[whole] <- "District Total"

  df$end_year <- as.integer(end_year)
  df$is_state <- df$level == "T"
  df$is_county <- FALSE
  df$is_district <- whole
  df$is_school <- df$level == "S"
  # Charter schools have county 80. Vintages without that code do not say.
  df$is_charter <- if ("80" %in% df$county_id) df$county_id == "80" else
    ifelse(df$is_school | df$is_district, NA, FALSE)
  df$is_charter_sector <- FALSE
  df$is_allpublic <- FALSE
  attr(df, "source") <- result
  df
}

# Printed "*" is suppressed and a blank does not apply; both are missing.
.nj_rc_number <- function(x) {
  x <- trimws(x)
  x[!grepl("^([0-9]+([.][0-9]*)?|[.][0-9]+)$", x)] <- NA_character_
  as.numeric(x)
}

.nj_rc_flags <- c("is_state", "is_county", "is_district", "is_school",
                  "is_charter", "is_charter_sector", "is_allpublic")
.nj_rc_ids <- c("end_year", "county_id", "county_name", "district_id",
                "district_name", "school_id", "school_name")

.nj_rc_year <- function(end_year, years, what) {
  if (length(end_year) != 1L || !end_year %in% years) {
    stop(what, " available for end_year ", paste(range(years), collapse = "-"),
         ".", call. = FALSE)
  }
}

#' Average daily attendance rates, 2002-2011
#'
#' Student attendance rates by school and grade from the New Jersey School Report
#' Cards. The attendance rate is the share of enrolled days on which students
#' were present. It is not chronic absenteeism, which counts students who missed
#' 10 percent or more of their days: see [fetch_absence()], which starts in 2013.
#'
#' @param end_year School-year end year, 2002 to 2011.
#'
#' @return A data frame with one row per school and grade for which a rate is
#'   printed, plus the statewide rows: identifiers, `grade_level`,
#'   `attendance_rate` (percent, 0 to 100) and the entity flags. `grade_level`
#'   is `PK`, `K`, `01` to `12`, `UNGRADED_SPED` (ungraded special education),
#'   `VOCATIONAL` (all grades of a vocational school) or `TOTAL`. There are no
#'   district rows and no student groups.
#' @export
#'
#' @examples
#' \dontrun{
#' attendance <- fetch_attendance_rate(2011)
#'
#' attendance %>%
#'   dplyr::filter(is_state)
#'
#' purrr::map_dfr(2002:2011, fetch_attendance_rate) %>%
#'   dplyr::filter(is_state, grade_level == "TOTAL")
#' }
fetch_attendance_rate <- function(end_year) {
  .nj_rc_year(end_year, .nj_attendance_years, "Attendance rates are")
  df <- .nj_rc_history_sheet(end_year, "attendance")
  result <- attr(df, "source")
  grades <- c(pk = "PK", kg = "K", stats::setNames(sprintf("%02d", 1:12), paste0("g", 1:12)),
              sped = "UNGRADED_SPED", vock12 = "VOCATIONAL", total = "TOTAL")
  grades <- grades[names(grades) %in% names(df)]
  out <- tidyr::pivot_longer(df[c(.nj_rc_ids, names(grades), .nj_rc_flags)],
                             dplyr::all_of(names(grades)), names_to = "grade_level",
                             values_to = "token")
  out <- out[!is.na(out$token) & nzchar(trimws(out$token)), ]
  out$grade_level <- unname(grades[out$grade_level])
  out$attendance_rate <- .nj_rc_number(out$token)
  # The 2011 table fills grades a school does not have with 0.
  out <- out[is.na(out$attendance_rate) | out$attendance_rate > 0, ]
  attach_source_results(
    out[c(.nj_rc_ids, "grade_level", "attendance_rate", .nj_rc_flags)],
    source_result_record(result, "report_card_history", end_year, "attendance")
  )
}

#' Graduation rates before the cohort method, 2001-2010
#'
#' The graduation rate printed on the New Jersey School Report Cards for the
#' classes of 2001 to 2010. New Jersey moved to the four-year adjusted cohort
#' rate with the class of 2011 ([fetch_grad_rate()]), which gives lower numbers.
#' The two must not be joined into one series.
#'
#' The state's secondary school figure falls from 97.8 percent for 2002 to 89.4
#' for 2003, in the same workbook, so 2001 and 2002 should not be compared with
#' later years either. The report card files do not explain the change.
#'
#' @param end_year Class year, 2001 to 2010. The class of 2005-06 is `2006`.
#'
#' @return A data frame with one row per school (and per district in 2008 to
#'   2010) that has a rate, plus two statewide rows: identifiers,
#'   `state_grouping`, `grad_rate` (a fraction from 0 to 1), `methodology` and
#'   the entity flags. NJDOE printed no single statewide rate. `state_grouping`
#'   is `"secondary"` (regular, comprehensive and charter secondary schools) or
#'   `"vocational"` on the statewide rows and missing elsewhere.
#' @export
#'
#' @examples
#' \dontrun{
#' class_2010 <- fetch_report_card_grad_rate(2010)
#'
#' class_2010 %>%
#'   dplyr::filter(is_state)
#'
#' purrr::map_dfr(2003:2010, fetch_report_card_grad_rate)
#' }
fetch_report_card_grad_rate <- function(end_year) {
  .nj_rc_year(end_year, .nj_rc_grad_years, "Report card graduation rates are")
  df <- .nj_rc_history_sheet(end_year, "postgrad")
  result <- attr(df, "source")
  rate <- .nj_rc_number(df$pctgrad)
  if (any(rate > 100, na.rm = TRUE)) stop("A graduation rate is above 100.", call. = FALSE)
  df$grad_rate <- rate / 100
  df$methodology <- "report card"
  df$state_grouping <- ifelse(df$is_state, unname(c(`222` = "secondary",
                                                    `555` = "vocational")[df$school_id]),
                              NA_character_)
  if (anyNA(df$state_grouping[df$is_state])) {
    stop("Unrecognized statewide grouping.", call. = FALSE)
  }
  out <- df[!is.na(df$pctgrad) & nzchar(trimws(df$pctgrad)),
            c(.nj_rc_ids, "state_grouping", "grad_rate", "methodology", .nj_rc_flags)]
  attach_source_results(
    tibble::as_tibble(out),
    source_result_record(result, "report_card_history", end_year, "graduation")
  )
}

.nj_rc_dropout <- function(end_year) {
  df <- .nj_rc_history_sheet(end_year, "dropout")
  result <- attr(df, "source")
  groups <- c(wdrp = "white", bdrp = "black", hdrp = "hispanic",
              ndrp = "american indian", adrp = "asian",
              hwdrp = "pacific islander", hwndrp = "pacific islander",
              tdrp = "multiracial", twodrp = "multiracial",
              mdrp = "male", fdrp = "female",
              sedrp = "students with disabilities",
              ledrp = "limited english proficiency",
              lepdrp = "limited english proficiency",
              eddrp = "economically disadvantaged", totdrp = "total population")
  measures <- grep("drp$", names(df), value = TRUE)
  if (!all(measures %in% names(groups))) {
    stop("Unrecognized dropout group for ", end_year, ".", call. = FALSE)
  }
  out <- tidyr::pivot_longer(df[c(.nj_rc_ids, measures, .nj_rc_flags)],
                             dplyr::all_of(measures), names_to = "subgroup",
                             values_to = "dropout_rate_token")
  out$subgroup <- unname(groups[out$subgroup])
  out$dropout_rate <- .nj_rc_number(out$dropout_rate_token)
  out$dropout_rate_state <- NA_real_
  # Three sets of cells are not the rates their headings say, and are kept only
  # as printed tokens. In 2006 and 2007 the program groups never exceed the
  # school total in about 300 school-years, against roughly half of schools from
  # 2008: they are shares of all students. In 2011 every group is such a share
  # (race and gender each add up to the total in 107 of 107 districts), and the
  # school totals are all printed 0.0 beside groups with dropouts.
  program <- out$subgroup %in% c("students with disabilities",
                                 "limited english proficiency",
                                 "economically disadvantaged")
  unusable <- (end_year %in% 2006:2007 & program) |
    (end_year == 2011 & (out$subgroup != "total population" | out$is_school))
  out$dropout_rate[unusable] <- NA_real_
  attach_source_results(
    out[c(.nj_rc_ids, "subgroup", "dropout_rate", "dropout_rate_token",
          "dropout_rate_state", .nj_rc_flags)],
    source_result_record(result, "report_card_history", end_year, "dropout")
  )
}

#' Statewide test results by student group, 2002 and 2003
#'
#' ESPA, NJASK grade 4, GEPA and HSPA results by race, gender and program from the
#' 2003 School Report Card database. It is the only published source found for
#' spring 2003, and adds the race and gender results that the 2002 files read by
#' [fetch_early_assessment()] leave out. [fetch_old_nj_assess()] starts in 2004.
#' The two 2002 sources agree statewide for ESPA and GEPA. They differ slightly
#' for HSPA: 84,199 students tested in language arts here, 84,509 there.
#'
#' @param end_year 2002 or 2003.
#' @param test One of `"ESPA"` (2002), `"NJASK"` (2003), `"GEPA"` or `"HSPA"`.
#'
#' @return A data frame with one row per entity, subject and student group, with
#'   `grade`, `subgroup`, `test_name`, `number_tested`, the three level percents,
#'   `suppressed` and the entity flags. Group names follow
#'   `fetch_old_nj_assess(tidy = TRUE)`; `asian` includes Pacific Islanders, and
#'   `lep` is the printed "LEP", which the layout does not define further.
#'   District Factor Group rows have `is_dfg` and their letter in `dfg`. A group
#'   with no printed count has no row. The 2002 grade 8 table prints some
#'   district science lines more than once with different figures. Every copy is
#'   returned and marked `publisher_repeated`; do not choose between them.
#' @export
#'
#' @examples
#' \dontrun{
#' njask <- fetch_report_card_assessment(2003, "NJASK")
#'
#' njask %>%
#'   dplyr::filter(is_state, test_name == "mathematics")
#'
#' fetch_report_card_assessment(2002, "GEPA") %>%
#'   dplyr::filter(is_school, subgroup == "black")
#' }
fetch_report_card_assessment <- function(end_year, test) {
  .nj_rc_year(end_year, .nj_rc_assessment_years, "Report card test results are")
  tests <- if (end_year == 2002) c(ESPA = "ESPA", GEPA = "GEPA", HSPA = "HSPA") else
    c(NJASK = "ASK4", GEPA = "GEPA", HSPA = "HSPA")
  test <- toupper(test)
  if (length(test) != 1L || !test %in% names(tests)) {
    stop("For ", end_year, ", test must be one of: ",
         paste(names(tests), collapse = ", "), ".", call. = FALSE)
  }
  df <- .nj_rc_history_sheet(end_year, "assessment")
  result <- attr(df, "source")
  df <- df[df$testprg == tests[[test]], , drop = FALSE]
  key <- df[c("county_id", "district_id", "school_id", "dfg", "level", "subject")]
  df$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
  groups <- c(t = "total_population", m = "male", f = "female", w = "white", b = "black",
              a = "asian", n = "american_indian", h = "hispanic", o = "other",
              g = "general_education", s = "special_education", mg = "migrant",
              l = "lep", e = "ed")
  subjects <- c(L = "language_arts", M = "mathematics", S = "science")
  if (!all(df$subject %in% names(subjects))) stop("Unrecognized subject.", call. = FALSE)
  rows <- lapply(names(groups), function(g) {
    cells <- df[paste0(g, c("test", "pp", "p", "ap"))]
    out <- df[c(.nj_rc_ids, "dfg", .nj_rc_flags, "publisher_repeated")]
    out$is_dfg <- df$level == "F"
    out$assess_name <- test
    out$grade <- c(ESPA = 4L, NJASK = 4L, GEPA = 8L, HSPA = 11L)[[test]]
    out$subgroup <- groups[[g]]
    out$test_name <- unname(subjects[df$subject])
    out$suppressed <- rowSums(!is.na(cells) & cells == "*") > 0
    out$number_tested <- .nj_rc_number(cells[[1L]])
    out$partially_proficient <- .nj_rc_number(cells[[2L]])
    out$proficient <- .nj_rc_number(cells[[3L]])
    out$advanced_proficient <- .nj_rc_number(cells[[4L]])
    out[!is.na(cells[[1L]]) & nzchar(trimws(cells[[1L]])), ]
  })
  out <- dplyr::bind_rows(rows)
  none <- !is.na(out$number_tested) & out$number_tested == 0
  out[none, c("partially_proficient", "proficient", "advanced_proficient")] <- NA_real_
  attach_source_results(
    tibble::as_tibble(out[c(
      .nj_rc_ids, "dfg", "assess_name", "grade", "subgroup", "test_name",
      "number_tested", "partially_proficient", "proficient", "advanced_proficient",
      "suppressed", .nj_rc_flags, "is_dfg", "publisher_repeated")]),
    source_result_record(result, "report_card_history", end_year, test)
  )
}

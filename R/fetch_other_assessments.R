.assessment_extra_sources <- function() {
  utils::read.csv(system.file("extdata", "other-assessment-sources.csv", package = "njschooldata"),
    stringsAsFactors = FALSE)
}

.assessment_extra_read <- function(source, parse) {
  result <- download_source(source$url, source_type = tools::file_ext(source$url))
  path <- source_result_data(result)
  on.exit(.release_source_result(result), add = TRUE)
  out <- parse(path)
  if (!nrow(out)) stop("No printed assessment rows for these selectors.", call. = FALSE)
  out$end_year <- as.integer(source$end_year)
  out$source_file <- basename(utils::URLdecode(source$url))
  out$source_url <- source$url; out$source_sha256 <- result$digest
  out
}

.parse_apa <- function(path, year) {
  if (year > 2015) {
    directory <- tempfile("njschooldata-apa-"); dir.create(directory)
    on.exit(unlink(directory, recursive = TRUE), add = TRUE)
    path <- utils::unzip(path, files = "state_summary.xls", exdir = directory)
  }
  sheets <- readxl::excel_sheets(path)
  out <- lapply(sheets, function(sheet) {
    x <- readxl::read_excel(path, sheet = sheet, col_types = "text")
    # The first column is a publisher reporting-group code (ST/NS/SN/DFG),
    # never a district or school identifier. The source layout defines these.
    names(x)[1:3] <- c("reporting_group_code", "grade", "cycle")
    x$source_row <- seq_len(nrow(x)) + 1L
    cols <- setdiff(names(x), c("reporting_group_code", "grade", "cycle", "source_row"))
    x <- tidyr::pivot_longer(x, dplyr::all_of(cols), names_to = "source_measure", values_to = "value")
    x <- .assessment_printed_cells(x, "value")
    x$performance_level <- ifelse(grepl(" PP Scie$", x$source_measure), "Partially Proficient",
      ifelse(grepl(" AP Scie$", x$source_measure), "Advanced Proficient",
        ifelse(grepl(" P Scie$", x$source_measure), "Proficient", NA_character_)))
    x$source_sheet <- sheet
    x$source_member <- "state_summary.xls"
    x$is_state <- x$reporting_group_code == "ST"
    x$is_district <- FALSE; x$is_school <- FALSE
    x$publication_scope <- "state_summary_reporting_groups"
    x$district_id <- NA_character_; x$school_id <- NA_character_
    x$assess_name <- "APA"; x$subject <- "science"
    key <- x[c("reporting_group_code", "grade", "cycle", "source_measure")]
    x$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
    x
  })
  dplyr::bind_rows(out)
}

.nj_early_apa_years <- 2006:2014

# The 2006-2014 workbooks cover three subjects, and place the grade column (and
# a year, project or cycle label) at either end of the sheet.
.parse_early_apa <- function(path) {
  subjects <- c(Lang = "ela", Math = "math", Scie = "science")
  out <- lapply(readxl::excel_sheets(path), function(sheet) {
    x <- readxl::read_excel(path, sheet = sheet, col_types = "text", .name_repair = "minimal")
    names(x) <- trimws(gsub("[[:space:]]+", " ", names(x)))
    names(x) <- sub("^Pacif ic ", "Pacific ", names(x))
    label <- intersect(c("Year", "Project", "Cycle"), names(x))
    if (names(x)[1L] != "Statewide" || !"Grade" %in% names(x) || anyDuplicated(names(x))) {
      stop("Unrecognized APA sheet: ", sheet, call. = FALSE)
    }
    x$reporting_group_code <- trimws(x$Statewide)
    x$grade <- trimws(x$Grade)
    x$cycle <- if (length(label)) x[[label]] else NA_character_
    x$source_row <- seq_len(nrow(x)) + 1L
    x <- x[setdiff(names(x), c("Statewide", "Grade", label))]
    x <- x[!is.na(x$reporting_group_code) & !is.na(x$grade), ]
    ids <- c("reporting_group_code", "grade", "cycle", "source_row")
    x <- tidyr::pivot_longer(x, -dplyr::all_of(ids), names_to = "source_measure",
                             values_to = "value")
    x <- .assessment_printed_cells(x, "value")
    level <- sub("^.* (PP|P|AP) (Lang|Math|Scie)$", "\\1", x$source_measure)
    x$performance_level <- unname(c(PP = "Partially Proficient", P = "Proficient",
                                    AP = "Advanced Proficient")[level])
    x$source_sheet <- sheet
    x$source_member <- NA_character_
    x$is_state <- x$reporting_group_code == "ST"
    x$is_district <- FALSE
    x$is_school <- FALSE
    x$publication_scope <- "state_summary_reporting_groups"
    x$district_id <- NA_character_
    x$school_id <- NA_character_
    x$assess_name <- "APA"
    # A count of students processed belongs to no single subject.
    x$subject <- unname(subjects[sub("^.* ", "", x$source_measure)])
    key <- x[c("reporting_group_code", "grade", "cycle", "source_measure")]
    x$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
    x
  })
  dplyr::bind_rows(out)
}

#' Fetch Alternate Proficiency Assessment results
#'
#' The 2006-2014 publications cover language arts, mathematics and science, told
#' apart by `subject`; it is missing for the count of students processed, which
#' belongs to no single subject. The 2015-2017 publications assess science only,
#' because language arts and mathematics had moved to DLM. These are state summary reporting groups, including DFG
#' groups; their printed codes are not district identifiers. Each numeric field
#' is returned as a separate `source_measure`, with its original token and status.
#' The printed performance levels are Partially Proficient, Proficient and
#' Advanced Proficient. No values are summed, inferred or scaled.
#' @param end_year School-year end, 2006-2017.
#' @return A data frame of printed measures with source sheet/row and provenance.
#' @export
#' @examples
#' \dontrun{
#' fetch_apa(2015)
#' subset(fetch_apa(2016), is_state & source_sheet == "Total")
#' subset(fetch_apa(2017), !is.na(performance_level))
#' }
fetch_apa <- function(end_year) {
  if (length(end_year) == 1L && end_year %in% .nj_early_apa_years) {
    url <- .publisher_source_url(paste0("apa-", end_year))
    return(.assessment_extra_read(list(url = url, end_year = end_year), .parse_early_apa))
  }
  source <- .assessment_extra_sources()
  source <- source[source$type == "assessment_apa" & source$end_year == end_year, ]
  if (nrow(source) != 1L) stop("APA coverage is 2006-2017.", call. = FALSE)
  .assessment_extra_read(source, function(path) .parse_apa(path, end_year))
}

.parse_fall_parcc <- function(path, source) {
  measures <- c("valid_scores", "pct_met_exceeded", paste0("pct_l",1:5), "median_score")
  columns <- c("subgroup", measures, "scale_score_range")
  if (tools::file_ext(path) == "xlsx") {
    x <- readxl::read_excel(path, range = readxl::cell_limits(c(3L,1L),c(NA,10L)), col_types = "text")
    names(x) <- columns
    x$source_row <- seq_len(nrow(x)) + 3L
    group <- "Total"
    groups <- character(nrow(x))
    for (i in seq_len(nrow(x))) {
      if (!is.na(x$valid_scores[i]) && x$valid_scores[i] == "Valid Scores") group <- x$subgroup[i]
      groups[i] <- group
    }
    x$subgroup_type <- groups
    x <- x[!is.na(x$valid_scores) & x$valid_scores != "Valid Scores", ]
    x$source_sheet <- readxl::excel_sheets(path)[1]
    x$source_page <- NA_integer_
  } else {
    pages <- pdftools::pdf_text(path); rows <- list()
    for (p in seq_along(pages)) {
      lines <- strsplit(pages[p], "\n", fixed = TRUE)[[1]]; group <- NA_character_
      for (i in seq_along(lines)) {
        line <- trimws(lines[i])
        if (line %in% c("TOTAL", "RACE/ETHNICITY", "GENDER", "SUBGROUP", "GRADE")) group <- line
        cells <- strsplit(line, "[[:space:]]{2,}")[[1]]
        if (length(cells) != 10L || !all(grepl("^(?:[0-9][0-9,.]*|\\.[0-9]+|\\*|N|[<>][0-9]+)$", cells[2:9]))) next
        r <- as.data.frame(as.list(stats::setNames(cells, columns)), stringsAsFactors = FALSE)
        r$subgroup_type <- group; r$source_row <- i; r$source_page <- p
        r$source_sheet <- NA_character_; rows[[length(rows)+1L]] <- r
      }
    }
    x <- dplyr::bind_rows(rows)
  }
  if (!nrow(x)) stop("No PARCC fall summary rows parsed.")
  x <- .assessment_printed_cells(x, measures)
  x$scale_score_range_token <- x$scale_score_range
  range <- trimws(x$scale_score_range)
  printed <- !is.na(range) & grepl("^[0-9]+[[:space:]]*/[[:space:]]*[0-9]+$", range)
  x$scale_score_range_status <- ifelse(is.na(range) | range == "", "not_reported",
    ifelse(printed, "published", "suppressed_or_non_numeric"))
  x$scale_score_range <- ifelse(printed, x$scale_score_range_token, NA_character_)
  x$assess_name <- "PARCC Fall"; x$administration <- "fall"
  x$administration_year <- as.integer(source$end_year) - 1L
  x$test_code <- source$test_code; x$subject <- source$subject
  x$publication_scope <- "state_summary"; x$is_state <- TRUE
  x$is_district <- FALSE; x$is_school <- FALSE
  x$district_id <- NA_character_; x$school_id <- NA_character_
  key <- x[c("subgroup_type", "subgroup")]
  x$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
  x
}

#' Fetch fall PARCC state summaries
#'
#' Keeps fall administrations separate from spring PARCC/NJSLA. Only state
#' summaries are published at these index links. The five printed performance
#' levels and the printed met/exceeded percentage are retained independently.
#' Mask and range tokens remain available; no combined percentage is computed.
#' @param end_year School-year end, 2016-2019 (fall 2015-fall 2018).
#' @param test_code Optional publisher file/test code, e.g. `"Grade10"` in 2018
#'   or `"ELA10"` in 2019. NULL returns all six published tests.
#' @return A data frame with source rows, tokens, statuses and provenance.
#' @export
#' @examples
#' \dontrun{
#' fetch_parcc_fall(2018)
#' fetch_parcc_fall(2018, "AlgebraI")
#' subset(fetch_parcc_fall(2019), subgroup == "All Students")
#' }
fetch_parcc_fall <- function(end_year, test_code = NULL) {
  sources <- .assessment_extra_sources()
  sources <- sources[sources$type == "assessment_parcc_fall" & sources$end_year == end_year, ]
  if (!is.null(test_code)) sources <- sources[sources$test_code %in% test_code, ]
  if (!nrow(sources)) stop("No fall PARCC publication for these selectors.", call. = FALSE)
  dplyr::bind_rows(lapply(seq_len(nrow(sources)), function(i) {
    source <- sources[i, ]
    .assessment_extra_read(source, function(path) .parse_fall_parcc(path, source))
  }))
}

.parse_start_strong <- function(path, source, test_code = NULL) {
  if (source$end_year == 2021) return(.parse_start_strong_pilot(path, source, test_code))
  sheets <- readxl::excel_sheets(path)
  out <- lapply(sheets, function(sheet) {
    old <- source$end_year == 2022
    width <- if (!old) 14L else switch(sheet, `State Level` = 6L, `District Level` = 9L, `School Level` = 11L)
    header <- if (old) 4L else 3L
    x <- readxl::read_excel(path, sheet = sheet, col_types = "text",
      range = readxl::cell_limits(c(header,1L),c(NA,width)))
    if (old) {
      names(x) <- switch(sheet,
        `State Level` = c("test_code","subgroup","valid_scores",paste0("pct_l",1:3)),
        `District Level` = c("test_code","district_id","county_name","district_name","subgroup","valid_scores",paste0("pct_l",1:3)),
        `School Level` = c("test_code","district_id","school_id","county_name","district_name","school_name","subgroup","valid_scores",paste0("pct_l",1:3)))
      x$is_state <- sheet == "State Level"; x$is_district <- sheet == "District Level"; x$is_school <- sheet == "School Level"
      if (!"district_id" %in% names(x)) x$district_id <- NA_character_
      if (!"school_id" %in% names(x)) x$school_id <- NA_character_
      x$publication_scope <- "school_district_state"
    } else {
      names(x) <- c("county_id","county_name","district_id","district_name","school_id","school_name",
        "subgroup_type","subgroup","registered_to_test","not_tested","valid_scores",paste0("pct_l",1:3))
      x$test_code <- source$test_code
      x$is_state <- !is.na(x$county_id) & toupper(trimws(x$county_id)) == "STATE"
      x$is_district <- !x$is_state & (is.na(x$school_id) | x$school_id %in% c("District","999"))
      x$is_school <- !x$is_state & !x$is_district
      x$publication_scope <- "school_district_state"
    }
    x$source_row <- seq_len(nrow(x)) + header
    x <- x[!is.na(x$subgroup) & !is.na(x$test_code), ]
    if (!is.null(test_code)) x <- x[x$test_code %in% test_code, ]
    if (!nrow(x)) return(NULL)
    measures <- intersect(c("valid_scores",paste0("pct_l",1:3),"registered_to_test","not_tested"),names(x))
    x <- .assessment_printed_cells(x, measures)
    x$source_sheet <- sheet; x$assess_name <- "Start Strong"
    x$administration <- "fall"; x$administration_year <- as.integer(source$end_year) - 1L
    x$subject <- ifelse(grepl("^ELA",x$test_code),"ela",ifelse(grepl("^SC",x$test_code),"science","math"))
    key <- x[c("test_code","district_id","school_id","subgroup")]
    if ("subgroup_type" %in% names(x)) key$subgroup_type <- x$subgroup_type
    x$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
    x
  })
  dplyr::bind_rows(out)
}

# The fall 2020 pilot: one sheet of district totals, all students.
.parse_start_strong_pilot <- function(path, source, test_code = NULL) {
  sheet <- readxl::excel_sheets(path)
  x <- suppressMessages(readxl::read_excel(path, sheet = sheet, col_types = "text", skip = 1L))
  printed <- c("AGG Description", "AGG Group Description", "Assessment Year", "District Code", "District Name", "District Name2",
    "Test Code", "Valid Scores", "Percent Strong Support May Be Needed (Level 1)", "Precent Some Support May Be Needed (Level 2)",
    "Percent Less Support May Be Needed (Level 3)")
  if (length(sheet) != 1L || !identical(names(x), printed)) stop("Unexpected Start Strong pilot layout.", call. = FALSE)
  names(x) <- c("aggregation", "subgroup", "assessment_year", "district_id", "district_name_upper", "district_name",
    "test_code", "valid_scores", paste0("pct_l", 1:3))
  x$source_row <- seq_len(nrow(x)) + 2L
  x <- x[!is.na(x$test_code), ]
  if (!all(x$aggregation == "District" & x$subgroup == "Total" & x$assessment_year == "2020-2021")) {
    stop("Unexpected Start Strong pilot rows.", call. = FALSE)
  }
  x[c("aggregation", "assessment_year", "district_name_upper")] <- NULL
  x$school_id <- NA_character_
  x$is_state <- FALSE; x$is_district <- TRUE; x$is_school <- FALSE
  x$publication_scope <- "district"
  if (!is.null(test_code)) x <- x[x$test_code %in% test_code, ]
  if (!nrow(x)) return(x)
  x <- .assessment_printed_cells(x, c("valid_scores", paste0("pct_l", 1:3)))
  x$source_sheet <- sheet; x$assess_name <- "Start Strong"
  x$administration <- "fall"; x$administration_year <- 2020L
  x$subject <- ifelse(grepl("^ELA", x$test_code), "ela", ifelse(grepl("^SC", x$test_code), "science", "math"))
  key <- x[c("test_code", "district_id")]
  x$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
  x
}

#' Fetch fall Start Strong assessment results
#'
#' Start Strong is a separate assessment with three printed support levels.
#' Serves fall 2020 (school-year end 2021), fall 2021 (end 2022) and fall 2022
#' (end 2023), including science. Fall 2020 was a pilot that districts chose to
#' join: NJDOE prints district totals only, with no state row, so the districts
#' do not stand for New Jersey. Each test stays identified by its publisher test code. Identifiers
#' retain the exact strings printed in that year's files; no cross-year joins.
#' Repeated identities are flagged and every row is retained. Values are never
#' summed or filled; masked percentages such as `<10` remain NA with their token.
#' @param end_year School-year end, 2021 to 2023.
#' @param test_code Optional publisher test code (e.g. `"ELA04"`, `"ALG01"`,
#'   `"SC06"`). NULL returns every published test.
#' @return A data frame of printed counts and three performance percentages,
#'   each with tokens and statuses, plus file/URL/digest and sheet/row provenance.
#' @export
#' @examples
#' \dontrun{
#' fetch_start_strong(2022, "ALG01")
#' subset(fetch_start_strong(2023, "ELA04"), is_state)
#' fetch_start_strong(2023, "SC06")
#' }
fetch_start_strong <- function(end_year, test_code = NULL) {
  sources <- .assessment_extra_sources()
  sources <- sources[sources$type == "assessment_start_strong" & sources$end_year == end_year, ]
  if (!is.null(test_code)) sources <- sources[sources$test_code == "all" | sources$test_code %in% test_code, ]
  if (!nrow(sources)) stop("Start Strong coverage is fall 2020 to fall 2022 (end years 2021 to 2023).", call. = FALSE)
  dplyr::bind_rows(lapply(seq_len(nrow(sources)), function(i) {
    source <- sources[i, ]
    .assessment_extra_read(source, function(path) .parse_start_strong(path, source, test_code))
  }))
}

.assessment_extra_years <- function(type) {
  sources <- .assessment_extra_sources()
  sort(unique(sources$end_year[sources$type == type]))
}

.assessment_extra_urls <- function(type, year) {
  sources <- .assessment_extra_sources()
  sources$url[sources$type == type & sources$end_year == year]
}

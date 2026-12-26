.dlm_sources <- function() {
  utils::read.csv(system.file("extdata", "dlm-sources.csv", package = "njschooldata"),
    stringsAsFactors = FALSE)
}

# Whole-cell parsing retains every suppression/range token beside its value.
.assessment_printed_cells <- function(data, columns) {
  for (column in columns) {
    token <- as.character(data[[column]])
    text <- trimws(token)
    numeric <- !is.na(text) & grepl("^-?(?:(?:[0-9]+|[0-9]{1,3}(?:,[0-9]{3})+)(?:\\.[0-9]+)?|\\.[0-9]+)$", text)
    value <- rep(NA_real_, length(text))
    value[numeric] <- as.numeric(gsub(",", "", text[numeric], fixed = TRUE))
    data[[paste0(column, "_token")]] <- token
    data[[paste0(column, "_status")]] <- ifelse(is.na(text) | text == "", "not_reported",
      ifelse(numeric, "published", "suppressed_or_non_numeric"))
    data[[column]] <- value
  }
  data
}

# No identifiers are supplied for a summary that printed none.
.parse_dlm <- function(path, end_year, subj, grade = NULL) {
  sheets <- readxl::excel_sheets(path)
  sheets <- sheets[sheets != "Overview"]
  if (end_year == 2018) sheets <- sheets[grepl(if (subj == "ela") "ELA" else "Math", sheets)]
  grades <- as.integer(sub(".*?([0-9]+)$", "\\1", sheets))
  if (!is.null(grade)) {
    keep <- grades %in% grade
    sheets <- sheets[keep]; grades <- grades[keep]
  }
  if (!length(sheets)) stop("No published DLM sheet for these selectors.", call. = FALSE)
  out <- lapply(seq_along(sheets), function(i) {
    summary <- end_year == 2018
    header <- if (end_year == 2019) 3L else 4L
    width <- if (summary) 6L else if (end_year == 2019) 14L else 13L
    raw <- readxl::read_excel(path, sheet = sheets[i], col_types = "text",
      range = readxl::cell_limits(c(header, 1L), c(NA, width)), .name_repair = "minimal")
    source_row <- seq_len(nrow(raw)) + header
    if (summary) {
      names(raw) <- c("subgroup", "valid_scores", paste0("pct_l", 1:4))
      # Repeated table headings contain the literal Valid Scores, not values.
      keep <- !is.na(raw$valid_scores) & raw$valid_scores != "Valid Scores"
      raw <- raw[keep, ]; source_row <- source_row[keep]
      raw$county_id <- NA_character_; raw$district_id <- NA_character_
      raw$school_id <- NA_character_; raw$subgroup_type <- NA_character_
      raw$is_state <- TRUE; raw$is_district <- FALSE; raw$is_school <- FALSE
      raw$publication_scope <- "state_summary"
    } else {
      if (end_year == 2019) { raw <- raw[-1L] }
      names(raw) <- c("county_id", "county_name", "district_id", "district_name",
        "school_id", "school_name", "subgroup_type", "subgroup", "valid_scores", paste0("pct_l", 1:4))
      keep <- !is.na(raw$subgroup) & !is.na(raw$subgroup_type)
      raw <- raw[keep, ]; source_row <- source_row[keep]
      raw$is_state <- raw$county_id == "State"
      raw$is_state[is.na(raw$is_state)] <- FALSE
      raw$is_district <- !raw$is_state & (is.na(raw$school_id) | raw$school_id %in% c("District", "999"))
      raw$is_school <- !raw$is_state & !raw$is_district
      raw$publication_scope <- "school_district_state"
    }
    raw <- .assessment_printed_cells(raw, c("valid_scores", paste0("pct_l", 1:4)))
    raw$end_year <- as.integer(end_year); raw$assess_name <- "DLM"
    raw$subject <- subj; raw$grade <- as.character(grades[i])
    raw$source_sheet <- sheets[i]; raw$source_row <- source_row
    # Flag every copy of a repeated identity; no first/last winner is selected.
    key <- raw[c("county_id", "district_id", "school_id", "subgroup_type", "subgroup")]
    raw$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
    raw
  })
  dplyr::bind_rows(out)
}

#' Fetch Dynamic Learning Maps alternate assessment results
#'
#' Serves the original NJDOE workbooks, separately from NJSLA. Includes ELA and
#' mathematics in 2016-2018 (state summary only), 2019 and 2022-2026, and science in
#' 2019 (state summary PDF) and 2022-2026. No results were
#' published here for 2020 or 2021. Each row retains its original sheet and row.
#' No counts, percentages or combined proficiency values are calculated.
#' The four DLM performance levels are Emerging, Approaching, At Target and
#' Advanced (`pct_l1` through `pct_l4`). Masked cells retain their token and status.
#' The 2026 files have 23 rows with no student group name (ELA 10, mathematics
#' 10, science 3), each for one student. They are not served.
#' @param end_year School year end.
#' @param subj One of `"ela"`, `"math"`, `"science"`.
#' @param grade Optional printed grade; NULL returns every grade in the workbook.
#' @return A data frame with printed values, tokens, statuses, identifiers as
#'   printed, source file/URL/digest, and `publisher_repeated` flags.
#' @export
#' @examples
#' \dontrun{
#' fetch_dlm(2025)
#' subset(fetch_dlm(2025, "science"), is_state)
#' fetch_dlm(2018, "math", grade = 3)
#' }
fetch_dlm <- function(end_year, subj = "ela", grade = NULL) {
  subj <- match.arg(subj, c("ela", "math", "science"))
  if (length(end_year) == 1L && end_year %in% .nj_early_dlm_years && subj != "science") {
    url <- .publisher_source_url(paste0("dlm-", end_year))
    return(.assessment_extra_read(
      list(url = url, end_year = end_year),
      function(path) .parse_dlm_summary_pdf(path, end_year, subj, grade)
    ))
  }
  sources <- .dlm_sources()
  source <- sources[sources$end_year == end_year & sources$subject %in% c(subj, "all"), ]
  if (nrow(source) != 1L || (end_year == 2018 && subj == "science")) {
    stop("No published DLM workbook held for these year/subject selectors.", call. = FALSE)
  }
  result <- download_source(source$url, source_type = if (grepl("\\.pdf$", source$url)) "pdf" else "xlsx")
  path <- source_result_data(result)
  on.exit(.release_source_result(result), add = TRUE)
  data <- if (grepl("\\.pdf$", source$url)) {
    .parse_dlm_science_summary(path, grade)
  } else .parse_dlm(path, end_year, subj, grade)
  data$source_file <- basename(utils::URLdecode(source$url))
  data$source_url <- source$url; data$source_sha256 <- result$digest
  data
}

.parse_dlm_science_summary <- function(path, grade = NULL) {
  pages <- pdftools::pdf_text(path)
  rows <- list()
  for (p in seq_along(pages)) {
    lines <- strsplit(pages[p], "\n", fixed = TRUE)[[1]]
    title <- grep("Science - (?:[0-9]+|High School) SY", lines, value = TRUE, perl = TRUE)
    if (length(title) != 1L) stop("DLM science PDF grade heading changed.")
    g <- sub(".*Science - ([0-9]+|High School) SY.*", "\\1", title)
    if (g != "High School") g <- as.character(as.integer(g))
    if (!is.null(grade) && !g %in% grade) next
    group <- NA_character_
    for (i in seq_along(lines)) {
      cells <- strsplit(trimws(lines[i]), "[[:space:]]{2,}")[[1]]
      if (length(cells) && cells[1] %in% c("Total", "Race/Ethnicity", "Gender", "Subgroup")) group <- cells[1]
      if (length(cells) != 6L || !all(grepl("^(?:[0-9][0-9,.]*|\\*|N|[<>][0-9]+)$", cells[-1]))) next
      rows[[length(rows)+1L]] <- data.frame(subgroup = cells[1], subgroup_type = group,
        valid_scores = cells[2], pct_l1 = cells[3], pct_l2 = cells[4],
        pct_l3 = cells[5], pct_l4 = cells[6], grade = g, source_page = p,
        source_row = i, stringsAsFactors = FALSE)
    }
  }
  if (!length(rows)) stop("No published DLM science PDF rows for these selectors.")
  out <- .assessment_printed_cells(dplyr::bind_rows(rows), c("valid_scores", paste0("pct_l",1:4)))
  out$end_year <- 2019L; out$assess_name <- "DLM"; out$subject <- "science"
  out$county_id <- NA_character_; out$district_id <- NA_character_; out$school_id <- NA_character_
  out$is_state <- TRUE; out$is_district <- FALSE; out$is_school <- FALSE
  out$publication_scope <- "state_summary"; out$source_sheet <- NA_character_
  key <- out[c("grade", "subgroup_type", "subgroup")]
  out$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
  out
}

.nj_early_dlm_years <- 2016:2017

# The 2016 and 2017 results are PDF tables, one page per grade and subject, for
# the state only.
.parse_dlm_summary_pdf <- function(path, end_year, subj, grade = NULL) {
  label <- c(ela = "English Language Arts", math = "Mathematics")[[subj]]
  rows <- list()
  for (page in pdftools::pdf_text(path)) {
    lines <- strsplit(page, "\n", fixed = TRUE)[[1]]
    title <- trimws(grep("SY - [0-9]{4}-[0-9]{4}", lines, value = TRUE))
    if (length(title) != 1L || !endsWith(title, paste0(end_year - 1, "-", end_year))) {
      stop("DLM summary page heading changed.", call. = FALSE)
    }
    if (!startsWith(title, label)) next
    g <- if (grepl("High School", title)) "High School" else
      as.character(as.integer(sub("^.*[Gg][Rr][Aa][Dd][Ee] - ([0-9]+) SY.*$", "\\1", title)))
    if (!is.null(grade) && !g %in% as.character(grade)) next
    group <- NA_character_
    for (i in seq_along(lines)) {
      cells <- strsplit(trimws(lines[i]), "[[:space:]]{2,}")[[1]]
      if (length(cells) == 1L && cells %in% c("TOTAL", "RACE/ETHNICITY", "GENDER", "SUBGROUP")) {
        group <- cells
      }
      if (length(cells) != 6L || !all(grepl("^([0-9][0-9,.]*|[*])$", cells[-1]))) next
      rows[[length(rows) + 1L]] <- data.frame(
        subgroup = sub("[~^]$", "", cells[1]), subgroup_type = group,
        valid_scores = cells[2], pct_l1 = cells[3], pct_l2 = cells[4],
        pct_l3 = cells[5], pct_l4 = cells[6], grade = g, source_row = i,
        stringsAsFactors = FALSE
      )
    }
  }
  if (!length(rows)) stop("No published DLM rows for these selectors.", call. = FALSE)
  out <- .assessment_printed_cells(dplyr::bind_rows(rows),
                                   c("valid_scores", paste0("pct_l", 1:4)))
  out$assess_name <- "DLM"
  out$subject <- subj
  out$county_id <- NA_character_
  out$district_id <- NA_character_
  out$school_id <- NA_character_
  out$is_state <- TRUE
  out$is_district <- FALSE
  out$is_school <- FALSE
  out$publication_scope <- "state_summary"
  out$source_sheet <- NA_character_
  key <- out[c("grade", "subgroup_type", "subgroup")]
  out$publisher_repeated <- duplicated(key) | duplicated(key, fromLast = TRUE)
  out
}

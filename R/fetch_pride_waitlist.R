#' Pride Academy Charter School waiting list for 2025–26
#'
#' Reads the school description in Pride Academy's NJDOE-hosted FY2025
#' financial report. The report says "Summer 2025" and does not give a
#' specific observation date. Grade and residence counts are separate
#' breakdowns and their printed sums differ. No cross-tabulation is implied.
#'
#' @return A data frame with school name, school year, observation period,
#'   grain, grade, residency, count, source URL and PDF page. Missing grade
#'   or residency means that dimension was not published for that row.
#' @export
fetch_pride_waitlist <- function() {
  root <- system.file("extdata", "source-contract", "contracts",
                      "new_jersey_waitlist_sources", package = "njschooldata")
  if (!nzchar(root)) .historical_error("metadata", "Missing waitlist source registration")
  contract <- jsonlite::read_json(file.path(root, "contract.json"))
  manifest <- jsonlite::read_json(file.path(root, "artifact-manifest.json"))
  selection <- historical_select(contract, manifest, "fetch_pride_waitlist",
    list(file_id = "pride-acfr-2025"), .nj_release_repository)
  .nj_release_call(function() historical_with_assets(selection, function(paths, workspace) {
    pages <- pdftools::pdf_text(paths[["pride-acfr-2025"]])
    .nj_pride_waitlist_pages(pages, manifest$artifacts[[1L]]$source_identity)
  }, root = .nj_release_root(), offline = .nj_release_offline()))
}

.nj_pride_waitlist_pages <- function(pages, source_url) {
  normalize <- function(x) {
    x <- gsub("[‐‑‒–—]", "-", x)
    trimws(gsub("[[:space:]]+", " ", x))
  }
  pages <- vapply(pages, normalize, character(1))
  page <- grep("Waiting List for 2025-2026 by grade level", pages, fixed = TRUE)
  if (length(page) != 1L || !grepl("School Name: Pride Academy Charter School", pages[page], fixed = TRUE)) {
    stop("Pride Academy waitlist source section missing or ambiguous", call. = FALSE)
  }
  text <- pages[page]
  capture <- function(pattern) {
    m <- regmatches(text, regexec(pattern, text, perl = TRUE))[[1L]]
    if (!length(m)) stop("Pride Academy waitlist source field missing", call. = FALSE)
    m[-1L]
  }
  period <- capture("as of (Summer [0-9]{4}):")[1L]
  grade_text <- capture("as of Summer [0-9]{4}: (.*?)\\. Waitlist within")[1L]
  pieces <- strsplit(grade_text, ", | and ", perl = TRUE)[[1L]]
  matches <- lapply(pieces, function(x) regmatches(x,
    regexec("^([0-9]+)(?:st|nd|rd|th) Grade: ([0-9]+)$", x, perl = TRUE))[[1L]])
  if (any(lengths(matches) != 3L)) stop("Unrecognized Pride Academy grade count", call. = FALSE)
  grade <- vapply(matches, `[[`, "", 2L)
  count <- as.integer(vapply(matches, `[[`, "", 3L))
  if (anyDuplicated(grade)) stop("Duplicate Pride Academy grade", call. = FALSE)
  resident <- capture("Waitlist within the district/region of residence was ([0-9]+)")[1L]
  nonresident <- capture("Waitlist of non-resident/region of residence was ([0-9]+)")[1L]
  data.frame(school_name = "Pride Academy Charter School", school_year = "2025-2026",
    observation_period = period, grain = c(rep("grade", length(grade)), rep("residency", 2L)),
    grade = c(grade, NA_character_, NA_character_),
    residency = c(rep(NA_character_, length(grade)), "within district/region", "non-resident"),
    n_waitlisted = c(count, as.integer(resident), as.integer(nonresident)),
    source_url = source_url, source_page = page, stringsAsFactors = FALSE)
}

#' Community Charter School of Paterson waiting list for 2025–26
#'
#' Reads the enrollment outlook in the NJDOE-hosted FY2025 financial report.
#' The school reports a student count as of June 30. It gives no grade,
#' residence or application breakdown for this count.
#'
#' @return A data frame with school name, school year, observation period,
#'   grain, grade, residency, waiting-list count, source URL and PDF page.
#' @export
fetch_community_paterson_waitlist <- function() {
  root <- system.file("extdata", "source-contract", "contracts",
                      "new_jersey_waitlist_sources", package = "njschooldata")
  if (!nzchar(root)) .historical_error("metadata", "Missing waitlist source registration")
  contract <- jsonlite::read_json(file.path(root, "contract.json"))
  manifest <- jsonlite::read_json(file.path(root, "artifact-manifest.json"))
  selection <- historical_select(contract, manifest, "fetch_community_paterson_waitlist",
    list(file_id = "community-paterson-acfr-2025"), .nj_release_repository)
  artifact <- Filter(function(a) identical(a$artifact_id, "community-paterson-acfr-2025"),
                     manifest$artifacts)[[1L]]
  .nj_release_call(function() historical_with_assets(selection, function(paths, workspace) {
    pages <- pdftools::pdf_text(paths[["community-paterson-acfr-2025"]])
    .nj_community_paterson_waitlist_pages(pages, artifact$source_identity)
  }, root = .nj_release_root(), offline = .nj_release_offline()))
}

.nj_community_paterson_waitlist_pages <- function(pages, source_url) {
  pages <- gsub("[’‘]", "'", pages)
  pages <- trimws(gsub("[[:space:]]+", " ", pages))
  page <- grep("students were on CCSP's waiting list for the 2025-2026 school year", pages,
               fixed = TRUE)
  if (length(page) != 1L || !grepl("Enrollment Outlook", pages[page], fixed = TRUE)) {
    stop("Community Charter Paterson waitlist source section missing or ambiguous", call. = FALSE)
  }
  match <- regmatches(pages[page], regexec(
    "as of (June 30th), ([0-9]+) students were on CCSP's waiting list for the 2025-2026 school year",
    pages[page], perl = TRUE))[[1L]]
  if (length(match) != 3L) stop("Community Charter Paterson waitlist field missing", call. = FALSE)
  data.frame(school_name = "Community Charter School of Paterson", school_year = "2025-2026",
    observation_period = match[2L], grain = "total", grade = NA_character_,
    residency = NA_character_, n_waitlisted = as.integer(match[3L]),
    source_url = source_url, source_page = page, stringsAsFactors = FALSE)
}

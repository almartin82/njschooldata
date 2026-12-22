#' Camden charter and Renaissance annual report waiting lists
#'
#' Reads Table 1 in the NJDOE-hosted Camden Prep 2024 and KIPP Cooper
#' Norcross 2022 reports. Each function returns the reporting entity's
#' current list as printed. The report dates do not establish the dates on
#' which the lists were counted. Camden Prep cites the charter rule and
#' KIPP cites the Renaissance rule.
#'
#' @return A data frame with the reported total and two residence rows.
#'   `source_value` preserves the printed value, including `N/A`, and
#'   `n_waitlisted` is missing for `N/A`. `source_label` identifies each
#'   printed measure. No grade counts are inferred.
#' @export
fetch_camden_prep_waitlist <- function() {
  .nj_camden_report_waitlist("camden-prep-2024-annual", "fetch_camden_prep_waitlist", "camden_prep")
}

#' @rdname fetch_camden_prep_waitlist
#' @export
fetch_kipp_cooper_norcross_waitlist <- function() {
  .nj_camden_report_waitlist("kipp-cooper-norcross-2022-annual",
                            "fetch_kipp_cooper_norcross_waitlist", "kipp_cooper_norcross")
}

.nj_camden_report_waitlist <- function(id, function_name, project) {
  root <- system.file("extdata", "source-contract", "contracts",
                      "new_jersey_waitlist_sources", package = "njschooldata")
  if (!nzchar(root)) .historical_error("metadata", "Missing waitlist source registration")
  contract <- jsonlite::read_json(file.path(root, "contract.json"))
  manifest <- jsonlite::read_json(file.path(root, "artifact-manifest.json"))
  selection <- historical_select(contract, manifest, function_name,
    list(file_id = id), .nj_release_repository)
  artifact <- Filter(function(a) identical(a$artifact_id, id), manifest$artifacts)[[1L]]
  .nj_release_call(function() historical_with_assets(selection, function(paths, workspace) {
    .nj_camden_report_waitlist_pages(pdftools::pdf_text(paths[[id]]), project, artifact$source_identity)
  }, root = .nj_release_root(), offline = .nj_release_offline()))
}

.nj_camden_report_waitlist_pages <- function(pages, project, source_url) {
  spec <- switch(project,
    camden_prep = list(name = "Uncommon Schools Camden Prep", year = "2024-2025",
      unit = "charter school", rule = "6A:11-4.6(a)2", total = "Current waiting list for 2024-2025 by grade level"),
    kipp_cooper_norcross = list(name = "KIPP Cooper Norcross, A New Jersey Nonprofit Corporation",
      year = "2022-2023", unit = "Renaissance project", rule = "6A:31-4.5(a)",
      total = "Current waiting list for 2022-2023"),
    stop("Unknown Camden waitlist report", call. = FALSE))
  pages <- trimws(gsub("[[:space:]]+", " ", pages))
  page <- unname(which(vapply(pages, function(p) grepl(spec$name, p, fixed = TRUE) &&
    grepl(spec$total, p, fixed = TRUE) && grepl(spec$rule, p, fixed = TRUE), logical(1))))
  if (length(page) != 1L) stop("Camden waitlist table missing or ambiguous", call. = FALSE)
  text <- pages[page]
  if (project == "kipp_cooper_norcross") {
    # PDF reading order places the values before the wrapped word "residence".
    text <- sub("(Waitlist within the district/region of) (N/A|[0-9]+) residence",
                "\\1 residence \\2", text, perl = TRUE)
    text <- sub("(Waitlist of non-resident district/region of) (N/A|[0-9]+) residence",
                "\\1 residence \\2", text, perl = TRUE)
  }
  labels <- c(spec$total, "Waitlist within the district/region of residence",
              "Waitlist of non-resident district/region of residence")
  value <- function(label) {
    pos <- regexpr(label, text, fixed = TRUE)
    if (pos < 0L) stop("Camden waitlist field missing", call. = FALSE)
    rest <- substring(text, pos + attr(pos, "match.length"))
    m <- regmatches(rest, regexec("^ (N/A|[0-9]+)(?: |$)", rest, perl = TRUE))[[1L]]
    if (length(m) != 2L) stop("Camden waitlist value missing", call. = FALSE)
    m[2L]
  }
  raw <- vapply(labels, value, "", USE.NAMES = FALSE)
  count <- rep(NA_integer_, length(raw))
  count[raw != "N/A"] <- as.integer(raw[raw != "N/A"])
  data.frame(school_name = spec$name, school_year = spec$year, reporting_unit = spec$unit,
    rule = spec$rule, observation_period = "Current", grain = c("total", "residency", "residency"),
    residency = c(NA_character_, "within district/region", "non-resident district/region"),
    source_label = labels, source_value = raw, n_waitlisted = count,
    source_url = source_url, source_page = page, stringsAsFactors = FALSE)
}

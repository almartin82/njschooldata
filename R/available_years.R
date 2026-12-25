.nj_year_fetchers <- c(
  enrollment = "fetch_enr", absence = "fetch_absence",
  assessment_apa = "fetch_apa", assessment_parcc_fall = "fetch_parcc_fall",
  assessment_start_strong = "fetch_start_strong", assessment_dlm = "fetch_dlm", assessment_legacy = "fetch_old_nj_assess", assessment = "fetch_parcc", assessment_njgpa = "fetch_njgpa", graduation = "fetch_grad_rate",
  finance = "fetch_finance", sped = "fetch_sped",
  sped_share = "fetch_sped_share", ell = "fetch_ell",
  stability = "fetch_stability", sped_environment = "fetch_sped_environment",
  staff = "fetch_staff_demographics", facilities = "fetch_facilities",
  facility_gis = "fetch_facility_gis", directory = "fetch_directory",
  industry_credentials = "fetch_industry_credentials", school_day = "fetch_school_day",
  pride_waitlist = "fetch_pride_waitlist",
  community_paterson_waitlist = "fetch_community_paterson_waitlist",
  camden_prep_waitlist = "fetch_camden_prep_waitlist",
  kipp_cooper_norcross_waitlist = "fetch_kipp_cooper_norcross_waitlist",
  sped_by_grade = "fetch_sped_by_grade",
  graduation_count = "fetch_grad_count",
  graduation_6yr = "fetch_6yr_grad_rate",
  graduation_crosstab = "fetch_grad_rate_crosstab",
  graduation_report_card = "fetch_report_card_grad_rate",
  dropout = "fetch_dropout_by_group",
  attendance = "fetch_attendance_rate",
  assessment_early = "fetch_early_assessment",
  assessment_hspt = "fetch_hspt",
  assessment_njbct = "fetch_njbct",
  assessment_report_card = "fetch_report_card_assessment",
  assessment_njask_science = "fetch_njask_science",
  assessment_access = "fetch_access",
  state_aid = "fetch_state_aid",
  essa_chronic_absence = "fetch_essa_chronic_absenteeism"
)

# Only verified families enter the coverage table in this wave.
.nj_live_years <- function() list(
  enrollment = get_source_years("enrollment"),
  assessment_apa = c(.nj_early_apa_years, .assessment_extra_years("assessment_apa")),
  assessment_parcc_fall = .assessment_extra_years("assessment_parcc_fall"),
  assessment_start_strong = .assessment_extra_years("assessment_start_strong"),
  assessment_dlm = sort(unique(c(.nj_early_dlm_years, .dlm_sources()$end_year))),
  assessment_legacy = get_source_years("njask"),
  assessment = get_source_years("parcc"),
  assessment_njgpa = get_source_years("njgpa"),
  graduation = .nj_grad_live_years,
  absence = .nj_absence_live_years,
  industry_credentials = get_source_years("spr"),
  school_day = get_source_years("spr"),
  pride_waitlist = 2026L,
  community_paterson_waitlist = 2026L,
  camden_prep_waitlist = 2025L,
  kipp_cooper_norcross_waitlist = 2023L,
  finance = .nj_finance_live_years,
  sped_share = get_valid_sped_share_years(),
  stability = 2024:2025,
  sped_environment = 2023:2025,
  # fetch_tges returns a list of tables, not one frame, so it stays undeclared.
  # Each of these is the registry entry the fetcher's own year guard reads.
  ell = get_source_years("ell"),
  sped = get_valid_sped_years(),
  sped_by_grade = get_valid_sped_by_grade_years(),
  graduation_count = get_source_years("grad_count"),
  graduation_6yr = get_source_years("grate_6yr"),
  graduation_crosstab = .nj_grad_crosstab_years[["4"]],
  graduation_report_card = .nj_rc_grad_years,
  dropout = c(.nj_rc_dropout_years, .nj_pr_dropout_years),
  attendance = .nj_attendance_years,
  assessment_early = sort(unique(.nj_early_assessments()$end_year)),
  assessment_hspt = 1999:2001,
  assessment_njbct = .nj_science_years$NJBCT,
  assessment_report_card = .nj_rc_assessment_years,
  assessment_njask_science = .nj_science_years$NJASK,
  assessment_access = get_source_years("access"),
  state_aid = get_source_years("state_aid", capability = "raw"),
  essa_chronic_absence = get_source_years("essa_chronic_absence")
)

# Catalogue queries inspect manifests, independent of runtime transport options.
.nj_shipped_artifacts <- function() {
  path <- system.file("extdata", "source-contract", "contracts",
    "new_jersey_shipped_sources", "artifact-manifest.json", package = "njschooldata")
  jsonlite::read_json(path)$artifacts
}

.nj_waitlist_artifacts <- function() {
  path <- system.file("extdata", "source-contract", "contracts",
    "new_jersey_waitlist_sources", "artifact-manifest.json", package = "njschooldata")
  jsonlite::read_json(path)$artifacts
}

.nj_held_source_urls <- function() {
  shipped <- Filter(function(a) identical(a$lineage$kind, "source"), .nj_shipped_artifacts())
  unique(c(vapply(shipped, function(a) a$source_identity$url, ""),
           names(.nj_release_documents()$by_url),
           vapply(.nj_waitlist_artifacts(), `[[`, "", "source_identity")))
}

# Bundled extracts are read by artifact id, rather than downloaded as a parent.
.nj_year_artifact_ids <- function(type, year) {
  switch(type,
    stability = c("spr-reference-guide", paste0("spr-school-", year, "-",
      if (year == 2024L) "6YrGraduationCohortProfile" else "GraduationCohortProfile"),
      if (year == 2025L) "spr-school-2025-HSPersistenceTargets"),
    sped_environment = c("environment-profiles", "environment-indicator5-definition",
                         "environment-5c-table"),
    character())
}

# URLs reached by an ordinary successful call. Enrollment stops at its first
# held candidate; state aid explicitly chooses a held archive over a live xlsx.
# Assessment has mandatory selectors, so coverage requires the entire grid.
.nj_year_source_urls <- function(type, year, held = .nj_held_source_urls()) {
  aid <- function() {
    urls <- resolve_source_url("state_aid", year)
    if (!urls[["direct"]] %in% held && urls[["archive"]] %in% held) {
      urls[["archive"]]
    } else urls[["direct"]]
  }
  local_urls <- function(ids) vapply(ids, function(id) {
    hit <- Filter(function(a) identical(a$artifact_id, id), .nj_shipped_artifacts())
    if (length(hit) == 1L) hit[[1]]$source_identity$url else paste0("missing-artifact:", id)
  }, "", USE.NAMES = FALSE)
  sped <- function() c(sped_classification_source(year)$url,
    if (year %in% 2023:2024) .sped_state_source(year)$url)
  unique(unname(switch(type,
    enrollment = resolve_source_url("enrollment", year)[1L],
    ell = ell_enr_zip_url(year),
    assessment = {
      grid <- .parcc_request_grid()
      grid <- grid[grid$end_year == year, ]
      vapply(seq_len(nrow(grid)), function(i) {
        grade <- grid$grade[i]
        if (grepl("^[0-9]+$", grade)) grade <- as.integer(grade)
        resolve_source_url("parcc", year, grade = grade, subject = grid$subject[i])
      }, "")
    },
    assessment_njgpa = vapply(c("ela", "math"), function(s) .njgpa_source_url(year, s), ""),
    assessment_apa = if (year %in% .nj_early_apa_years) {
      .publisher_source_url(paste0("apa-", year))
    } else .assessment_extra_urls(type, year),
    assessment_njbct = .publisher_source_url(.nj_science_source_id("NJBCT", year, NA)),
    assessment_njask_science = vapply(c(4L, 8L), function(grade) {
      .publisher_source_url(.nj_science_source_id("NJASK", year, grade))
    }, ""),
    assessment_parcc_fall = .assessment_extra_urls(type, year),
    assessment_start_strong = .assessment_extra_urls(type, year),
    assessment_dlm = if (year %in% .nj_early_dlm_years) {
      .publisher_source_url(paste0("dlm-", year))
    } else .dlm_sources()$url[.dlm_sources()$end_year == year],
    assessment_access = resolve_source_url("access", year),
    assessment_legacy = vapply(if (year < 2006) c(3L, 4L, 8L, 11L) else c(3:8, 11L),
      function(grade) .legacy_assessment_source_url(year, grade), ""),
    graduation = .graduation_source_descriptor(year)$url,
    graduation_count = resolve_source_url("grad_count", year),
    graduation_6yr = get_spr_6yr_grad_url(year),
    graduation_crosstab = .nj_grad_crosstab_url(year, 4L),
    graduation_report_card = , attendance = ,
    assessment_report_card = .nj_rc_history_url(year),
    dropout = if (year %in% .nj_rc_dropout_years) .nj_rc_history_url(year) else
      resolve_source_url("report_card", year, level = "school"),
    assessment_early = {
      early <- .nj_early_assessments()
      early$url[early$end_year == year]
    },
    assessment_hspt = .nj_hspt_files()$url[.nj_hspt_files()$end_year == max(year, 2000L)],
    industry_credentials = , school_day = get_spr_url(year),
    absence = if (year %in% .nj_pr_absence_years) {
      resolve_source_url("report_card", year, level = "school")
    } else get_spr_url(year),
    pride_waitlist = "https://www.nj.gov/education/finance/fp/acfr/search/25/6020.pdf",
    community_paterson_waitlist = "https://www.nj.gov/education/finance/fp/acfr/search/25/6021.pdf",
    camden_prep_waitlist = "https://www.nj.gov/education/chartsch/renaissance/reports/docs/camden/2024/CamdenPrep_AnnualReport_24.pdf",
    kipp_cooper_norcross_waitlist = "https://www.nj.gov/education/chartsch/renaissance/reports/docs/camden/2022/2022KIPP_AnnualReport.pdf",
    essa_chronic_absence = resolve_source_url("essa_chronic_absence", year),
    finance = c(
      if (finance_tges_report_year(year) %in% get_source_years("tges", "raw"))
        tges_url_for_year(finance_tges_report_year(year)),
      if (year %in% get_source_years("state_aid", "raw")) aid()),
    state_aid = aid(),
    sped = sped(),
    sped_by_grade = .SPED_GRADE_OPRA_URL,
    sped_share = c(.SPED_GRADE_OPRA_URL, ell_enr_zip_url(year),
                   if (year %in% get_valid_sped_years()) sped()),
    stability = local_urls(.nj_year_artifact_ids(type, year)),
    sped_environment = local_urls(.nj_year_artifact_ids(type, year)),
    stop("No source dependencies declared for ", type)
  )))
}

.nj_available_years_coverage <- function() {
  held <- .nj_held_source_urls()
  live <- .nj_live_years()
  rows <- lapply(names(live), function(type) {
    fetcher <- .nj_year_fetchers[[type]]
    years <- sort(unique(as.integer(live[[type]])))
    data.frame(type = type, end_year = years,
               mode = vapply(years, function(year) {
                 urls <- .nj_year_source_urls(type, year, held)
                 ids <- .nj_year_artifact_ids(type, year)
                 if (length(ids)) {
                   if (all(ids %in% vapply(.nj_shipped_artifacts(), `[[`, "", "artifact_id"))) "package" else "live"
                 } else if (length(urls) && all(urls %in% held)) "package" else "live"
               }, ""),
               fetcher = fetcher, stringsAsFactors = FALSE)
  })
  coverage <- do.call(rbind, rows)
  coverage[order(coverage$type, coverage$end_year), , drop = FALSE]
}

#' Get available end years by fetch family
#'
#' Reports years served by a type's fetcher. NJ fetchers automatically use
#' verified held sources where available and have no `source` argument. Coverage
#' is computed offline from the declarations the fetchers enforce. Years
#' requiring private stores are excluded. Use `get_assessment_selectors()` for
#' assessment grade/course, subject and test-code selectors.
#' Registry `package` mode describes the default configuration;
#' `options(njschooldata.release_sources = FALSE)` makes release-backed cells download live.
#'
#' Enrollment, absence, graduation, finance, sped, sped_by_grade, sped_share,
#' ell, graduation_count, graduation_6yr, graduation_crosstab (four-year
#' classes), graduation_report_card (before the cohort method), dropout,
#' attendance, assessment_access, state_aid
#' and essa_chronic_absence coverage is declared.
#' The school SPR types `school_day` and `industry_credentials` cover
#' durations and credential counts respectively. The separate credential
#' percentage sheet uses the 2024-25 layout.
#' Absence excludes 2020, when chronic absenteeism was not published.
#' Assessment types include assessment (PARCC/NJSLA), assessment_njgpa,
#' assessment_legacy, assessment_access, assessment_dlm, assessment_apa,
#' assessment_parcc_fall, assessment_start_strong, assessment_early (ESPA, GEPA
#' and HSPA before 2004), assessment_hspt, assessment_njbct (biology),
#' assessment_njask_science (2015-2017) and assessment_report_card (2002 and
#' 2003). PARCC/NJSLA and legacy
#' assessments require explicit grade/course selectors, and assessment_early a
#' test name. Other known fetch families
#' raise an error containing "coverage not yet declared".
#'
#' @param type A single fetch family name, such as `"enrollment"`, or `NULL`
#'   for all declared types.
#' @return With `type`, a sorted, unique integer vector of school year ends.
#'   With `NULL`, a data frame with columns `type`, `end_year`, and `fetcher`,
#'   ordered by type and year. Gaps in coverage remain visible.
#' @export
#' @examples
#' get_available_years("enrollment")
#' get_available_years()
#' coverage <- get_available_years()
#' subset(coverage, end_year == max(end_year))
get_available_years <- function(type = NULL) {
  coverage <- .nj_available_years_coverage()
  declared <- sort(unique(coverage$type))
  if (is.null(type)) return(coverage[c("type", "end_year", "fetcher")])
  if (!is.character(type) || length(type) != 1L || is.na(type) ||
      !type %in% names(.nj_year_fetchers)) {
    stop("Unknown type. Declared types: ", paste(declared, collapse = ", "),
         call. = FALSE)
  }
  if (!type %in% declared) {
    stop(type, ": coverage not yet declared", call. = FALSE)
  }
  coverage$end_year[coverage$type == type]
}

#' Discover assessment request selectors
#'
#' Lists the explicit selectors accepted by the existing assessment fetchers.
#' Legacy files contain all printed subjects together, indicated by `all`.
#' PARCC/NJSLA science and ACCESS English language proficiency remain distinct
#' tests. This catalogue does not download data or combine assessment results.
#' @return A data frame with type, fetcher, end_year, grade, subject and test_code.
#'   Use `test_code` for fall PARCC and Start Strong; APA returns all printed grades.
#' @export
#' @examples
#' get_assessment_selectors()
#' subset(get_assessment_selectors(), end_year == 2025)
#' subset(get_assessment_selectors(), type == "assessment_legacy")
get_assessment_selectors <- function() {
  modern <- .parcc_request_grid()
  modern$type <- "assessment"
  legacy <- do.call(rbind, lapply(get_source_years("njask"), function(y) {
    data.frame(end_year = y, grade = as.character(if (y < 2006) c(3, 4, 8, 11) else c(3:8, 11)),
      subject = "all", type = "assessment_legacy")
  }))
  gpa <- expand.grid(end_year = get_source_years("njgpa"), grade = "GP",
    subject = c("ela", "math"), type = "assessment_njgpa", stringsAsFactors = FALSE)
  access <- data.frame(end_year = get_source_years("access"), grade = "all",
    subject = "english_language_proficiency", type = "assessment_access")
  dlm <- do.call(rbind, lapply(seq_len(nrow(.dlm_sources())), function(i) {
    source <- .dlm_sources()[i, ]
    expand.grid(end_year = source$end_year,
      grade = as.character(if (source$subject == "science") {
        if (source$end_year == 2019) c("5", "8", "High School") else c(5, 8, 11)
      } else c(3:8, 11)),
      subject = if (source$subject == "all") c("ela", "math") else source$subject,
      type = "assessment_dlm", stringsAsFactors = FALSE)
  }))
  dlm <- rbind(dlm, expand.grid(end_year = .nj_early_dlm_years,
    grade = c(as.character(3:8), "High School"), subject = c("ela", "math"),
    type = "assessment_dlm", stringsAsFactors = FALSE))
  extra <- utils::read.csv(system.file("extdata", "other-assessment-selectors.csv", package = "njschooldata"),
    stringsAsFactors = FALSE)
  extra$grade <- NA_character_
  early <- .nj_early_assessments()
  early <- data.frame(end_year = early$end_year, grade = as.character(early$grade),
    subject = "all", test_code = early$test, type = "assessment_early")
  hspt <- data.frame(end_year = 1999:2001, grade = "11", subject = "all",
    type = "assessment_hspt")
  apa <- data.frame(end_year = .nj_early_apa_years, subject = "all", type = "assessment_apa")
  njbct <- data.frame(end_year = .nj_science_years$NJBCT, subject = "biology",
    type = "assessment_njbct")
  science <- expand.grid(end_year = .nj_science_years$NJASK, grade = c("4", "8"),
    subject = "science", type = "assessment_njask_science", stringsAsFactors = FALSE)
  report_card <- data.frame(end_year = rep(2002:2003, each = 3L),
    grade = c("4", "8", "11", "4", "8", "11"), subject = "all",
    test_code = c("ESPA", "GEPA", "HSPA", "NJASK", "GEPA", "HSPA"),
    type = "assessment_report_card")
  out <- dplyr::bind_rows(modern, legacy, gpa, access, dlm, extra, early, hspt, apa,
                          njbct, science, report_card)
  out$fetcher <- unname(.nj_year_fetchers[out$type])
  out <- out[order(out$type, out$end_year, out$subject, out$grade),
    c("type", "fetcher", "end_year", "grade", "subject", "test_code")]
  rownames(out) <- NULL
  out
}

# ==============================================================================
# Biology Competency Test, and grade 4 and 8 science after NJASK ended
# ==============================================================================
#
# State summary workbooks on five sheets (total and instructional groups,
# gender, ethnic, economic and migrant), each with the county, district and
# school codes. Every other column is named "<group> <measure> <subject>".

.nj_science_years <- list(NJBCT = 2010:2017, NJASK = 2015:2017)

.nj_science_source_id <- function(assess_name, end_year, grade) {
  if (assess_name == "NJBCT") paste0("njbct-", end_year) else
    paste0("njask-science-", grade, "-", end_year)
}

.nj_science_groups <- c(
  Total = "total_population", GE = "general_education", SE = "special_education",
  SEAccom = "sped_accomodations", LEP = "lep_current_former",
  CLEP = "lep_current", LEPC = "lep_current", FLEP = "lep_former", LEPF = "lep_former",
  NX = "not_exempt_from_passing", XP = "iep_exempt_from_passing",
  XT = "iep_exempt_from_taking",
  F = "female", M = "male", MI = "migrant", NMI = "nonmigrant",
  MigrY = "migrant", MigrN = "nonmigrant",
  W = "white", B = "black", A = "asian", P = "pacific_islander", H = "hispanic",
  I = "american_indian", O = "other", ED = "ed", NED = "non_ed",
  EcDisY = "ed", EcDisN = "non_ed"
)

.nj_science_measures <- c(
  "Enroll" = "number_enrolled", "Not Present" = "number_not_present",
  "Voids" = "number_of_voids", "Valid Classifications" = "number_of_valid_classifications",
  "APA" = "number_apa", "Valid Scale" = "number_valid_scale_scores",
  "PP" = "partially_proficient", "P" = "proficient", "AP" = "advanced_proficient",
  "Mean Scale" = "scale_score_mean", "Scale" = "scale_score_mean"
)

.parse_state_summary_science <- function(path, assess_name, end_year, grade) {
  ids <- c("County Code" = "county_code", "District Code" = "district_code",
           "School Code" = "school_code", "County Name" = "county_name",
           "District Name" = "district_name", "School Name" = "school_name",
           "DFG" = "dfg", "Special Needs" = "special_needs")
  measures <- names(.nj_science_measures)
  pattern <- paste0("^(.+?) (", paste(measures[order(-nchar(measures))], collapse = "|"),
                    ") (Lang|Math|Scie|Writ|Read)$")
  sheets <- lapply(readxl::excel_sheets(path), function(sheet) {
    x <- as.data.frame(readxl::read_excel(path, sheet = sheet, col_types = "text",
                                          .name_repair = "minimal"))
    names(x) <- trimws(gsub("[[:space:]]+", " ", names(x)))
    if (!identical(names(x)[seq_along(ids)], names(ids))) {
      stop("Unrecognized identifier columns on sheet ", sheet, call. = FALSE)
    }
    names(x)[seq_along(ids)] <- unname(ids)
    cells <- names(x)[-seq_along(ids)]
    if (!all(grepl(pattern, cells, perl = TRUE))) {
      stop("Unrecognized column on sheet ", sheet, call. = FALSE)
    }
    group <- gsub(" ", "", sub(pattern, "\\1", cells, perl = TRUE))
    measure <- sub(pattern, "\\2", cells, perl = TRUE)
    # Biology and grade 4 and 8 science print only the science block.
    science <- sub(pattern, "\\3", cells, perl = TRUE) == "Scie"
    if (!all(group %in% names(.nj_science_groups))) {
      stop("Unrecognized student group on sheet ", sheet, call. = FALSE)
    }
    other <- unlist(x[-seq_along(ids)][!science])
    if (any(!is.na(other) & nzchar(trimws(other)))) {
      stop("Unexpected results outside science on sheet ", sheet, call. = FALSE)
    }
    lapply(unique(group), function(g) {
      out <- x[seq_along(ids)]
      out$subgroup <- .nj_science_groups[[g]]
      out$test_name <- if (assess_name == "NJBCT") "biology" else "science"
      for (name in unique(unname(.nj_science_measures))) out[[name]] <- NA_character_
      for (k in which(group == g & science)) {
        out[[.nj_science_measures[[measure[k]]]]] <- x[[length(ids) + k]]
      }
      out
    })
  })
  out <- dplyr::bind_rows(unlist(sheets, recursive = FALSE))
  values <- unique(unname(.nj_science_measures))
  cells <- as.matrix(out[values])
  printed <- rowSums(!is.na(cells) & nzchar(trimws(cells))) > 0
  out$suppressed <- rowSums(!is.na(cells) & trimws(cells) == "*") > 0
  out[values] <- lapply(out[values], function(v) {
    v <- trimws(v)
    v[!grepl("^[0-9]+([.][0-9]+)?$", v)] <- NA_character_
    as.numeric(v)
  })
  out <- out[printed, , drop = FALSE]
  text <- unname(ids)
  out[text] <- lapply(out[text], function(v) {
    v <- trimws(v)
    ifelse(nzchar(v), v, NA_character_)
  })
  out <- data.frame(assess_name = assess_name, testing_year = as.integer(end_year),
                    grade = grade, out, stringsAsFactors = FALSE)
  out <- canonicalize_legacy_assess_school_code(out)
  out <- assign_legacy_assess_flags(out)
  rownames(out) <- NULL
  out
}

.fetch_state_summary_science <- function(assess_name, end_year, grade) {
  url <- .publisher_source_url(.nj_science_source_id(assess_name, end_year, grade))
  result <- download_source(url, source_type = "xls", timeout = 300)
  path <- source_result_data(result)
  on.exit(.release_source_result(result), add = TRUE)
  attach_source_results(
    .parse_state_summary_science(path, assess_name, end_year, grade),
    source_result_record(result, "state_summary_science", end_year,
                         paste(assess_name, grade))
  )
}

#' New Jersey Biology Competency Test results
#'
#' School, district, District Factor Group and state results of the NJBCT, the
#' end-of-course biology test given from 2010 to 2017.
#'
#' @param end_year School-year end year, 2010 to 2017.
#'
#' @return A data frame with one row per entity and student group. Column names
#'   and group names follow `fetch_old_nj_assess(tidy = TRUE)`, with
#'   `test_name` `"biology"`. `grade` is missing: students took the test when
#'   they took the course. Levels are percents. `suppressed` marks a row with a
#'   cell printed `*`; that cell is missing.
#' @export
#'
#' @examples
#' \dontrun{
#' biology <- fetch_njbct(2015)
#'
#' biology %>%
#'   dplyr::filter(is_state) %>%
#'   dplyr::select(subgroup, number_valid_scale_scores, partially_proficient)
#'
#' purrr::map_dfr(2010:2017, fetch_njbct)
#' }
fetch_njbct <- function(end_year) {
  years <- .nj_science_years$NJBCT
  if (length(end_year) != 1L || !end_year %in% years) {
    stop("NJBCT results are available for end_year ",
         paste(range(years), collapse = "-"), ".", call. = FALSE)
  }
  .fetch_state_summary_science("NJBCT", as.integer(end_year), NA_integer_)
}

#' NJASK science results after 2014
#'
#' Grade 4 and 8 science results for 2015 to 2017. NJASK science continued for
#' three years after PARCC replaced the language arts and mathematics tests.
#' [fetch_old_nj_assess()] has the science results through 2014, and
#' [fetch_parcc()] has the NJSLA science test from 2019. No science results
#' were released for the 2018 field test.
#'
#' @param end_year School-year end year, 2015 to 2017.
#' @param grade 4 or 8.
#'
#' @return A data frame with one row per entity and student group, laid out as
#'   in [fetch_njbct()] with `test_name` `"science"`.
#' @export
#'
#' @examples
#' \dontrun{
#' science <- fetch_njask_science(2016, 4)
#'
#' science %>%
#'   dplyr::filter(is_state, subgroup == "total_population")
#'
#' purrr::map_dfr(2015:2017, fetch_njask_science, grade = 8)
#' }
fetch_njask_science <- function(end_year, grade) {
  years <- .nj_science_years$NJASK
  if (length(end_year) != 1L || !end_year %in% years) {
    stop("NJASK science results after 2014 are available for end_year ",
         paste(range(years), collapse = "-"), ".", call. = FALSE)
  }
  if (length(grade) != 1L || !grade %in% c(4, 8)) {
    stop("grade must be 4 or 8.", call. = FALSE)
  }
  .fetch_state_summary_science("NJASK", as.integer(end_year), as.integer(grade))
}

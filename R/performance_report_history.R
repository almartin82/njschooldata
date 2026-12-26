# ==============================================================================
# Older Performance Reports: absence and dropout, end_year 2012-2016
# ==============================================================================
#
# The 2011-12 through 2015-16 school Performance Report workbooks predate the
# paired school and district databases read by fetch_spr_data(). They publish
# school rows only, identified by county, district and school code, with the
# names on a separate header sheet of the same workbook.

.nj_pr_absence_years <- 2013:2016
.nj_pr_dropout_years <- 2012:2016

.nj_pr_header_key <- function(names) {
  key <- toupper(gsub("[^A-Za-z]+", "_", names))
  lookup <- c(CO_CODE = "county_id", COUNTY_CODE = "county_id",
              DIST_CODE = "district_id", DISTRICT_CODE = "district_id",
              SCH_CODE = "school_id", SCHOOL_CODE = "school_id",
              CO_NAME = "county_name", COUNTY_NAME = "county_name",
              DIST_NAME = "district_name", DISTRICT_NAME = "district_name",
              SCH_NAME = "school_name", SCHOOL_NAME = "school_name")
  hit <- unname(lookup[key])
  ifelse(is.na(hit), names, hit)
}

# One sheet of an older workbook as text, with names joined from its header
# sheet and the standard identifier and entity columns attached.
.nj_pr_sheet <- function(end_year, sheet) {
  url <- resolve_source_url("report_card", end_year, level = "school")
  result <- download_source(url, source_type = "xlsx", timeout = 1200)
  path <- source_result_data(result)
  on.exit(.release_source_result(result), add = TRUE)

  squash <- function(x) toupper(gsub("[^A-Za-z]", "", x))
  sheets <- readxl::excel_sheets(path)
  read <- function(name) {
    at <- which(squash(sheets) == squash(name))
    if (length(at) != 1L) {
      stop("Performance Report workbook for end_year ", end_year,
           " has no single '", name, "' sheet.", call. = FALSE)
    }
    x <- readxl::read_excel(path, sheet = at, col_types = "text",
                            .name_repair = "minimal")
    x <- x[, !is.na(names(x)) & nzchar(names(x)), drop = FALSE]
    names(x) <- .nj_pr_header_key(names(x))
    x[!is.na(x$school_id), , drop = FALSE]
  }

  ids <- c("county_id", "district_id", "school_id")
  header <- unique(read("SCH HEADER")[
    c(ids, "county_name", "district_name", "school_name")])
  if (anyDuplicated(header[ids])) {
    stop("Performance Report header repeats a school code.", call. = FALSE)
  }
  df <- dplyr::left_join(read(sheet), header, by = ids)
  df$end_year <- end_year
  df <- assign_entity_flags(df)
  attach_source_results(
    df, source_result_record(result, "report_card", end_year, sheet)
  )
}

# A percent cell. NJDOE prints "-", "N", "N/A", "N/R" and "S" where no rate is
# shown; those are missing, never zero.
.nj_pr_percent <- function(x) {
  x <- trimws(sub("%$", "", trimws(x)))
  numeric <- !is.na(x) & grepl("^([0-9]+([.][0-9]*)?|[.][0-9]+)$", x)
  out <- rep(NA_real_, length(x))
  out[numeric] <- as.numeric(x[numeric])
  out
}

.nj_pr_school_only <- function(end_year, level, what) {
  if (!level %in% c("school", "district")) {
    stop("level must be one of 'school' or 'district'.", call. = FALSE)
  }
  if (level != "school") {
    stop(what, " for end_year ", end_year, " is published for schools only; ",
         "use level = \"school\".", call. = FALSE)
  }
}

.nj_pr_chronic_absence <- function(end_year, level = "school") {
  .nj_pr_school_only(end_year, level, "Chronic absenteeism")
  df <- .nj_pr_sheet(end_year, "CHRONIC ABSENTEEISM")
  records <- get_source_results(df)
  value <- intersect(c("PERCENT_CHRONIC_ABSENT", "SchoolChronicAbsenteeism"), names(df))
  if (length(value) != 1L) {
    stop("Chronic absenteeism column not found for end_year ", end_year, call. = FALSE)
  }
  df$subgroup <- "total population"
  df$chronically_absent_rate <- .nj_pr_percent(df[[value]])
  df$chronically_absent_count <- NA_real_
  df$zero_rate_withheld <- FALSE
  df$zero_rate_unreported <- FALSE
  out <- dplyr::select(
    df, end_year, county_id, county_name, district_id, district_name,
    school_id, school_name, subgroup, chronically_absent_rate,
    is_state, is_county, is_district, is_school,
    is_charter, is_charter_sector, is_allpublic, chronically_absent_count,
    zero_rate_withheld, zero_rate_unreported
  )
  attach_source_results(out, records)
}

# 2015-16 prints the same five day-count bands as 2016-17.
.nj_pr_days_absent <- function(end_year, level = "school") {
  .nj_pr_school_only(end_year, level, "Days absent")
  df <- .nj_pr_sheet(end_year, "Absenteeism")
  bands <- c("0Absences" = "abs_0", "1-5Absences" = "abs_1_5",
             "6-10Absences" = "abs_6_10", "11-15Absences" = "abs_11_15",
             "15+Absences" = "abs_15_plus")
  if (!all(names(bands) %in% names(df))) {
    stop("Unrecognized published Absenteeism bands", call. = FALSE)
  }
  names(df)[match(names(bands), names(df))] <- unname(bands)
  spr_schema_finish(df, "days_absent", end_year)
}

#' Dropout rates by student group, 2002-2016
#'
#' Annual school dropout rates by student group, from the New Jersey School
#' Report Card databases (2002 to 2011) and the 2011-12 through 2015-16 school
#' Performance Report workbooks. The dropout rate is a
#' one-year rate. It is not one minus the four-year cohort graduation rate.
#' [fetch_dropout_rates()] covers later years without student groups.
#'
#' @param end_year School-year end year, 2002 to 2016. The 2013-14 school year
#'   is `2014`.
#'
#' @return A data frame with one row per school and student group, plus the
#'   statewide row for 2002 to 2011 and district rows for 2007 to 2011:
#'   identifiers, `subgroup`, `dropout_rate` (percent, 0 to 100),
#'   `dropout_rate_token` (the cell as printed) and the entity flags. A cell
#'   printed `"-"`, `"N"`, `"N/A"` or `"S"` has a missing rate. In 2016 the
#'   workbook also prints a statewide rate for each group, kept in
#'   `dropout_rate_state`; that column is missing in earlier years. Male and
#'   female rates are printed through 2011 only. A few very small schools print
#'   a rate above 100; it is passed through.
#'
#'   Some printed cells are not the rates their headings say, so their
#'   `dropout_rate` is missing and only the token is kept: program groups in 2006
#'   and 2007, and in 2011 every group and every school total. In those years the
#'   group figures are shares of all students, and the 2011 school totals are all
#'   printed as zero. For 2011 that leaves district and state totals. The 2012
#'   workbook prints 0 for English learners in every school; those are missing too.
#' @export
#'
#' @examples
#' \dontrun{
#' dropout <- fetch_dropout_by_group(2016)
#'
#' dropout %>%
#'   dplyr::filter(district_id == "0110", subgroup == "total population")
#'
#' purrr::map_dfr(2012:2016, fetch_dropout_by_group)
#' }
fetch_dropout_by_group <- function(end_year) {
  years <- c(.nj_rc_dropout_years, .nj_pr_dropout_years)
  if (length(end_year) != 1L || !end_year %in% years) {
    stop("Dropout rates by student group are available for end_year ",
         paste(range(years), collapse = "-"), ".", call. = FALSE)
  }
  if (end_year %in% .nj_rc_dropout_years) return(.nj_rc_dropout(end_year))
  if (end_year == 2016) {
    df <- .nj_pr_sheet(end_year, "DropoutRateBySubgroup")
    records <- get_source_results(df)
    df$subgroup <- .nj_pr_group(df$Subgroup)
    df$dropout_rate_token <- df$SchoolRate
    df$dropout_rate_state <- .nj_pr_percent(df$StateRate)
  } else {
    df <- .nj_pr_sheet(end_year, "DROPOUT")
    records <- get_source_results(df)
    groups <- c(WDRP = "white", BDRP = "black", HDRP = "hispanic",
                NDRP = "american indian", ADRP = "asian",
                HWDRP = "pacific islander", TDRP = "multiracial",
                SEDRP = "students with disabilities",
                LEDRP = "limited english proficiency",
                EDDRP = "economically disadvantaged",
                TOTDRP = "total population")
    df <- tidyr::pivot_longer(df, dplyr::all_of(names(groups)),
                              names_to = "subgroup",
                              values_to = "dropout_rate_token")
    df$subgroup <- unname(groups[df$subgroup])
    df$dropout_rate_state <- NA_real_
  }
  df$dropout_rate <- .nj_pr_percent(df$dropout_rate_token)
  # Every one of the 301 English learner cells in the 2012 workbook is 0.
  if (end_year == 2012) {
    df$dropout_rate[df$subgroup == "limited english proficiency"] <- NA_real_
  }
  out <- dplyr::select(
    df, end_year, county_id, county_name, district_id, district_name,
    school_id, school_name, subgroup, dropout_rate, dropout_rate_token,
    dropout_rate_state, is_state, is_county, is_district, is_school,
    is_charter, is_charter_sector, is_allpublic
  )
  attach_source_results(out, records)
}

.nj_pr_group <- function(x) {
  label <- tolower(trimws(x))
  known <- c("schoolwide" = "total population", "white" = "white",
             "african american" = "black", "hispanic" = "hispanic",
             "american indian" = "american indian", "asian" = "asian",
             "native hawaiian" = "pacific islander",
             "two or more races" = "multiracial",
             "english language learners" = "limited english proficiency")
  out <- unname(known[label])
  ifelse(is.na(out), clean_spr_subgroups(label), out)
}

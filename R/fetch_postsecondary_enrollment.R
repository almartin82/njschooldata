# -----------------------------------------------------------------------------
# Postsecondary Enrollment
# -----------------------------------------------------------------------------

#' Fetch Postsecondary Enrollment Rates from SPR Databases
#'
#' Downloads postsecondary enrollment rates from the NJ DOE School Performance
#' Reports (SPR) database workbooks.
#'
#' @param end_year A school year end year. Supported years are 2017 through 2025.
#'   Year is the end of the academic year; for example, use 2023 for the 2022-23
#'   school year.
#' @param level One of \code{"district"} or \code{"school"}. \code{"district"}
#'   returns district and state rows. \code{"school"} returns school, district,
#'   and state rows where present in the school workbook.
#'
#' @details
#' This fetcher reads two SPR database sheets and stacks them into one data
#' frame: \code{PostsecondaryEnrRatesFall} and
#' \code{PostsecondaryEnrRates16mos}. The fall sheet in database year \code{Y}
#' reports graduating class \code{Y}; the 16-month sheet in database year
#' \code{Y} reports graduating class \code{Y - 1}. This mapping was checked
#' against the \code{PostSecondaryEnrRateSummary} class-year trend rows in the
#' 2018-19, 2019-20, and 2020-21 SPR databases, and against the class-of-2020
#' fall enrollment drop in the 2019-20 database.
#'
#' \code{enrolled_any} is the share of the graduating class enrolled in
#' postsecondary education. The \code{enrolled_2yr}, \code{enrolled_4yr},
#' \code{enrolled_public}, \code{enrolled_private},
#' \code{enrolled_in_state}, and \code{enrolled_out_of_state} measures are
#' shares of enrolled graduates, not shares of all graduates.
#'
#' Values are returned as numeric lower/upper pairs for every measure. Plain
#' values such as \code{"57.1"} are returned with equal lower and upper bounds
#' and \code{value_format == "point"}. Range strings such as
#' \code{"69.8-72.0\%"} are returned without midpointing as lower and upper
#' bounds and \code{value_format == "range"}. A printed \code{"<10\%"} is
#' returned as an upper bound of 10 with a missing lower bound and
#' \code{value_format == "below"}. Suppressed or missing values stay missing;
#' they are never converted to zero.
#'
#' The source sheets carry "Statewide" as a student-group row under every
#' entity, repeating the state value. Those rows are promoted to one
#' state-reference row per measurement window (\code{is_state == TRUE}, entity
#' identifiers \code{NA}), so an entity's own total row is the only
#' \code{"total population"} row bearing its identifiers.
#'
#' The 2023-24 and 2024-25 SPR databases (end_year 2024 and 2025) carry these
#' sheets with no data rows or without them, because NJDOE moved the
#' postsecondary rates to standalone downloads on its School Performance Reports
#' "Additional Data" page (\code{2023_24_Postsecondary_Enrollment_Rates.xlsx} and
#' \code{2024_25_Postsecondary_Enrollment_Rates.xlsx}). For those two years this
#' function reads the standalone workbook, which prints school, district and
#' state rows in one table, with the same output columns. The 2024 workbook
#' holds the fall rate for the class of 2024 and the 16-month rate for the class
#' of 2023; the 2025 workbook holds the fall rate for the class of 2025 and the
#' 16-month rate for the class of 2024. Rates are printed as percentages (as
#' ranges, with an upper bound for graduates the National Student Clearinghouse
#' could not match); NJDOE prints no counts of graduates or enrollees in these
#' files. The class of 2025 has no 16-month rate yet.
#'
#' The measure is NJDOE's: the percentage of a school's high school graduates
#' (NJSLEDS student records) found enrolled in any postsecondary institution
#' (any college type, any state, per the National Student Clearinghouse) as of
#' the fall following graduation, or at any point within 16 months of
#' graduation.
#'
#' @return A data frame with database year, class year, measurement window,
#'   entity identifiers and names, subgroup, lower/upper measure columns,
#'   \code{value_format}, and entity aggregation flags.
#' @export
#'
#' @examples
#' \dontrun{
#' postsec <- fetch_postsecondary_enrollment(2023, level = "district")
#' school_postsec <- fetch_postsecondary_enrollment(2019, level = "school")
#' school_latest <- fetch_postsecondary_enrollment(2025, level = "school")
#' all_students <- subset(school_latest, subgroup == "total population" & is_school)
#' }
fetch_postsecondary_enrollment <- function(end_year, level = "district") {
  if (length(end_year) != 1 || is.na(end_year) || end_year != as.integer(end_year)) {
    stop("end_year must be a single integer from 2017 through 2025.", call. = FALSE)
  }
  end_year <- as.integer(end_year)

  if (end_year < 2017L || end_year > 2025L) {
    stop("end_year must be from 2017 through 2025.", call. = FALSE)
  }

  if (!level %in% c("school", "district")) {
    stop('level must be one of "school" or "district".', call. = FALSE)
  }

  if (end_year >= 2024L) {
    return(fetch_postsecondary_enrollment_standalone(end_year, level))
  }

  # Raw subgroup labels are required here: these sheets carry a "Statewide"
  # STUDENT GROUP row under every district, and the standard subgroup cleaner
  # maps both "Districtwide" and "Statewide" to "total population", which would
  # leave two indistinguishable total rows per district (the state's rate first).
  fall <- fetch_spr_data("PostsecondaryEnrRatesFall", end_year, level,
                         clean_subgroups = FALSE)
  month16 <- fetch_spr_data("PostsecondaryEnrRates16mos", end_year, level,
                            clean_subgroups = FALSE)

  fall <- normalize_postsecondary_enrollment_sheet(
    fall, end_year, "fall", end_year
  )
  month16 <- normalize_postsecondary_enrollment_sheet(
    month16, end_year, "16_month", end_year - 1L
  )

  out <- dplyr::bind_rows(fall, month16)

  id_cols <- c(
    "county_id", "county_name", "district_id", "district_name",
    "school_id", "school_name", "subgroup"
  )
  measure_cols <- as.vector(t(outer(
    c(
      "enrolled_any", "enrolled_2yr", "enrolled_4yr",
      "enrolled_public", "enrolled_private", "enrolled_in_state",
      "enrolled_out_of_state"
    ),
    c("lower", "upper"),
    paste,
    sep = "_"
  )))
  flag_cols <- names(out)[grepl("^is_", names(out))]

  out %>%
    dplyr::select(
      dplyr::any_of(c(
        "end_year", "class_year", "measurement_window", id_cols,
        measure_cols, "value_format", flag_cols
      )),
      dplyr::everything()
    )
}

normalize_postsecondary_enrollment_sheet <- function(df, end_year,
                                                     measurement_window,
                                                     class_year) {
  if (!"county_name" %in% names(df)) {
    df$county_name <- NA_character_
  }
  if (!"district_name" %in% names(df)) {
    df$district_name <- NA_character_
  }
  if (!"school_name" %in% names(df)) {
    df$school_name <- NA_character_
  }

  # "Statewide" rides these sheets as a STUDENT GROUP row under every entity,
  # repeating the same state value. Promote it to a real state-reference row:
  # state flags on, entity identity blanked (the entity ids it rides under are
  # not the value's identity), then dedupe to one state row per sheet. Only
  # after that are subgroup labels standardized, so "Statewide" can never be
  # conflated with an entity's own "Districtwide"/"Schoolwide" total row.
  if ("subgroup" %in% names(df)) {
    is_state_ref <- !is.na(df$subgroup) & tolower(trimws(df$subgroup)) == "statewide"
    if (any(is_state_ref)) {
      df$is_state[is_state_ref] <- TRUE
      if ("is_district" %in% names(df)) df$is_district[is_state_ref] <- FALSE
      if ("is_school" %in% names(df)) df$is_school[is_state_ref] <- FALSE
      if ("is_charter" %in% names(df)) df$is_charter[is_state_ref] <- FALSE
      for (col in c("county_id", "county_name", "district_id", "district_name",
                    "school_id", "school_name")) {
        if (col %in% names(df)) df[[col]][is_state_ref] <- NA_character_
      }
      state_rows <- df[is_state_ref, , drop = FALSE]
      # The repeated state value must be constant before deduplication; if the
      # sheet ever carries differing "Statewide" values, refuse rather than
      # silently keeping an arbitrary one.
      value_cols <- names(state_rows)[grepl("enrolled", names(state_rows), ignore.case = TRUE)]
      for (col in value_cols) {
        vals <- unique(state_rows[[col]][!is.na(state_rows[[col]])])
        if (length(vals) > 1) {
          stop(
            "Statewide reference rows disagree within one sheet (column ", col,
            "); refusing to deduplicate.",
            call. = FALSE
          )
        }
      }
      state_rows <- state_rows[!duplicated(state_rows$subgroup), , drop = FALSE]
      df <- rbind(df[!is_state_ref, , drop = FALSE], state_rows)
    }
    df$subgroup <- clean_spr_subgroups(df$subgroup)
  }

  map <- postsecondary_enrollment_measure_map(names(df), measurement_window)
  df <- dplyr::rename(df, !!!map)

  measure_names <- names(map)
  for (measure in measure_names) {
    parsed <- parse_postsecondary_enrollment_value(df[[measure]])
    df[[paste0(measure, "_lower")]] <- parsed$lower
    df[[paste0(measure, "_upper")]] <- parsed$upper
  }

  any_parsed <- parse_postsecondary_enrollment_value(df$enrolled_any)

  df %>%
    dplyr::mutate(
      end_year = end_year,
      class_year = class_year,
      measurement_window = measurement_window,
      value_format = any_parsed$value_format
    ) %>%
    dplyr::select(-dplyr::all_of(measure_names))
}

postsecondary_enrollment_measure_map <- function(nms, measurement_window) {
  if (measurement_window == "fall") {
    legacy_fall <- c(
      enrolled_any = "post_sec_enrolled_percent",
      enrolled_2yr = "postsec_enrolled_2_yr",
      enrolled_4yr = "postsec_enrolled_4_yr"
    )
    current_fall <- c(
      enrolled_any = "enrolled_percent",
      enrolled_2yr = "enrolled_2_yr",
      enrolled_4yr = "enrolled_4_yr"
    )

    standalone_fall <- c(
      enrolled_any = "enrolled_percent",
      enrolled_2yr = "enrolled_2_yr",
      enrolled_4yr = "enrolled_4_yr",
      enrolled_public = "enrolled_public",
      enrolled_private = "enrolled_private",
      enrolled_in_state = "enrolled_in_state",
      enrolled_out_of_state = "enrolled_out_state"
    )
    if (all(unname(standalone_fall) %in% nms)) {
      return(standalone_fall)
    }
    if (all(unname(legacy_fall) %in% nms)) {
      return(legacy_fall)
    }
    if (all(unname(current_fall) %in% nms)) {
      return(current_fall)
    }
  }

  if (measurement_window == "16_month") {
    legacy_16 <- c(
      enrolled_any = "enrolled_percent",
      enrolled_2yr = "enrolled_2_yr",
      enrolled_4yr = "enrolled_4_yr",
      enrolled_public = "enrolled_public",
      enrolled_private = "enrolled_private",
      enrolled_in_state = "enrolled_in_state",
      enrolled_out_of_state = "enrolled_out_of_state"
    )
    current_16 <- c(
      enrolled_any = "enrolled_percent",
      enrolled_2yr = "enrolled_2_yr",
      enrolled_4yr = "enrolled_4_yr",
      enrolled_public = "enrolled_public",
      enrolled_private = "enrolled_private",
      enrolled_in_state = "enrolled_in_state",
      enrolled_out_of_state = "enrolled_out_state"
    )

    if (all(unname(legacy_16) %in% nms)) {
      return(legacy_16)
    }
    if (all(unname(current_16) %in% nms)) {
      return(current_16)
    }
  }

  stop(
    paste0(
      "Unsupported postsecondary enrollment column layout for ",
      measurement_window, " sheet. Columns after clean_name_vector: ",
      paste(nms, collapse = ", ")
    ),
    call. = FALSE
  )
}

parse_postsecondary_enrollment_value <- function(x) {
  value <- trimws(as.character(x))
  value[value == ""] <- NA_character_
  value <- gsub("%", "", value, fixed = TRUE)

  lower <- rep(NA_real_, length(value))
  upper <- rep(NA_real_, length(value))
  value_format <- rep(NA_character_, length(value))

  is_range <- !is.na(value) & grepl("^\\s*-?\\d+(\\.\\d+)?\\s*-\\s*-?\\d+(\\.\\d+)?\\s*$", value)
  if (any(is_range)) {
    parts <- strsplit(value[is_range], "\\s*-\\s*")
    lower[is_range] <- as.numeric(vapply(parts, `[`, character(1), 1))
    upper[is_range] <- as.numeric(vapply(parts, `[`, character(1), 2))
    value_format[is_range] <- "range"
  }

  # NJDOE prints "<10%" for a few cells: only the upper bound is known, so
  # the lower bound stays missing.
  is_below <- !is.na(value) & grepl("^\\s*<\\s*\\d+(\\.\\d+)?\\s*$", value)
  if (any(is_below)) {
    upper[is_below] <- as.numeric(sub("^\\s*<\\s*", "", value[is_below]))
    value_format[is_below] <- "below"
  }

  is_point <- !is.na(value) & !is_range & grepl("^\\s*-?\\d+(\\.\\d+)?\\s*$", value)
  if (any(is_point)) {
    lower[is_point] <- as.numeric(value[is_point])
    upper[is_point] <- as.numeric(value[is_point])
    value_format[is_point] <- "point"
  }

  data.frame(lower = lower, upper = upper, value_format = value_format)
}

# NJDOE's standalone postsecondary workbooks (2023-24 and 2024-25). One table
# per measurement window prints school, district and state rows together; the
# header sits on row 12 of each sheet.
postsecondary_standalone_url <- function(end_year) {
  file <- sprintf("%d_%02d_Postsecondary_Enrollment_Rates.xlsx",
                  end_year - 1L, end_year %% 100L)
  paste0("https://www.nj.gov/education/spr/adddata/doc/", file)
}

fetch_postsecondary_enrollment_standalone <- function(end_year, level) {
  source_result <- download_source(
    postsecondary_standalone_url(end_year), source_type = "xlsx",
    timeout = 300, retries = 2L
  )
  on.exit(.release_source_result(source_result), add = TRUE)
  path <- source_result_data(source_result)

  sheets <- readxl::excel_sheets(path)
  fall_sheet <- grep("^Postsecondary Fall Enroll", sheets, value = TRUE)
  month16_sheet <- grep("^Postsecondary 16", sheets, value = TRUE)
  if (length(fall_sheet) != 1L || length(month16_sheet) != 1L) {
    stop("Postsecondary workbook sheets not recognized: ",
         paste(sheets, collapse = ", "), call. = FALSE)
  }

  fall <- normalize_postsecondary_enrollment_sheet(
    read_postsecondary_standalone_sheet(path, fall_sheet, end_year, level),
    end_year, "fall", end_year
  )
  month16 <- normalize_postsecondary_enrollment_sheet(
    read_postsecondary_standalone_sheet(path, month16_sheet, end_year, level),
    end_year, "16_month", end_year - 1L
  )
  dplyr::bind_rows(fall, month16) %>%
    dplyr::select(
      dplyr::any_of(c(
        "end_year", "class_year", "measurement_window", "county_id",
        "county_name", "district_id", "district_name", "school_id",
        "school_name", "subgroup"
      )),
      dplyr::everything()
    )
}

read_postsecondary_standalone_sheet <- function(path, sheet, end_year, level) {
  df <- readxl::read_excel(path, sheet = sheet, skip = 11, col_types = "text",
                           na = c("", "NA"))
  expected <- c(
    "CDS (County District School Code)", "County Code", "County Name",
    "District Code", "District Name", "School Code", "School Name",
    "Student Group", "School District State",
    "% of High School Graduated Enrolled in Any Institution",
    "% of Enrolled Attended 2-Year Institution",
    "% of Enrolled Attended 4-Year Institution",
    "% of Enrolled Attended Public Institution",
    "% of Enrolled Attended Private Institution",
    "% of Enrolled Attended In-State Institution",
    "% of Enrolled Attended Out-of-State Institution"
  )
  if (!identical(names(df), expected)) {
    stop("Postsecondary sheet '", sheet, "' header is not the expected layout: ",
         paste(names(df), collapse = " | "), call. = FALSE)
  }
  names(df) <- c(
    "cds", "county_id", "county_name", "district_id", "district_name",
    "school_id", "school_name", "subgroup", "entity_level",
    "enrolled_percent", "enrolled_2_yr", "enrolled_4_yr", "enrolled_public",
    "enrolled_private", "enrolled_in_state", "enrolled_out_state"
  )
  # The workbook closes with one "end of worksheet" sentinel row.
  df <- df[!is.na(df$entity_level), , drop = FALSE]
  if (!all(df$entity_level %in% c("School", "District", "State"))) {
    stop("Postsecondary sheet '", sheet, "' has an unrecognized entity level.",
         call. = FALSE)
  }
  df <- assign_entity_flags(
    df, district_school_ids = c("888", "999"), recognize_state_label = TRUE
  )
  # The workbook's own entity column must agree with the id-based flags.
  stopifnot(
    identical(df$is_state, df$entity_level == "State"),
    identical(df$is_district, df$entity_level == "District"),
    identical(df$is_school, df$entity_level == "School")
  )
  df$end_year <- end_year
  # State rows carry the state's own identity, not an entity's: blank the ids.
  state <- df$is_state
  for (col in c("county_id", "county_name", "district_id", "district_name",
                "school_id", "school_name")) {
    df[[col]][state] <- NA_character_
  }
  if (level == "district") {
    df <- df[!df$is_school, , drop = FALSE]
  }
  df$cds <- NULL
  df$entity_level <- NULL
  df
}

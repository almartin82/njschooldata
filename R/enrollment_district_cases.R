# Exact publisher cases, documented in inst/extdata/enrollment-district-cases.md.
# Applied to the processed wide counts before tidying or federal id attachment.
.enr_district_cases <- function(df) {
  cases <- utils::read.csv(system.file("extdata", "enrollment-district-cases.csv",
                                      package = "njschooldata"),
                           colClasses = "character", na.strings = "")
  cases <- cases[cases$end_year %in% as.character(df$end_year), ]
  df$source_district_id <- df$district_id
  df$printed_school_name <- df$school_name
  df$is_state_operated <- FALSE
  df$is_rollup <- FALSE
  df$is_district_part <- FALSE
  df$is_publisher_duplicate <- FALSE
  df$district_total_note <- NA_character_

  for (i in seq_len(nrow(cases))) {
    case <- cases[i, ]
    hit <- which(df$end_year == as.integer(case$end_year) &
                   df$district_id == case$district_id &
                   df$district_name == case$district_name &
                   df$county_id == case$county_id)
    if (case$action == "state_entity") {
      # County-qualified identity built from two printed codes. The native
      # district code and the original CDS code remain available unchanged.
      df$district_id[hit] <- paste(case$county_id, case$district_id, sep = "-")
      df$is_state_operated[hit] <- TRUE
      df$district_total_note[hit] <- case$reason
    } else if (case$action == "split") {
      totals <- hit[df$school_id[hit] == "999"]
      df$is_district_part[totals] <- TRUE
      df$district_total_note[totals] <- case$reason
      if (case$end_year == "2010" && case$district_id == "4670") {
        school <- hit[df$school_id[hit] == "070" & df$school_name[hit] == "OOL ONE"]
        df$school_name[school] <- "SCHOOL ONE"
      }
    } else if (case$action == "duplicate") {
      totals <- hit[df$school_id[hit] == "999"]
      # Mercer is the retained district total. Only an identical printed
      # Agency row is marked duplicate; no unmatched row is hidden.
      compare <- setdiff(names(df), "county_name")
      agency <- totals[df$county_name[totals] == "Agency"]
      mercer <- totals[df$county_name[totals] == "Mercer"]
      for (row in agency) {
        same <- vapply(mercer, function(other) {
          identical(as.list(df[row, compare]), as.list(df[other, compare]))
        }, logical(1))
        if (any(same)) {
          df$is_publisher_duplicate[row] <- TRUE
          df$district_total_note[row] <- case$reason
        }
      }
    }
  }

  bases <- cases[cases$action == "split" & cases$role %in% "base", ]
  count_cols <- names(get_enr_types())[vapply(get_enr_types(), identical,
                                            logical(1), "numeric")]
  count_cols <- intersect(setdiff(count_cols, "end_year"), names(df))
  for (i in seq_len(nrow(bases))) {
    base <- bases[i, ]
    part <- cases[cases$action == "split" & cases$role %in% "part" &
                    cases$end_year == base$end_year & cases$district_id == base$district_id, ]
    select <- df$end_year == as.integer(base$end_year) &
      df$district_id == base$district_id & df$county_id == base$county_id & df$school_id == "999"
    a <- df[which(select & df$district_name == base$district_name), ]
    b <- df[which(select & df$district_name == part$district_name), ]
    key <- c("program_code", "grade_level")
    # Inner join serves a rollup only when both printed program/grade rows exist.
    paired <- dplyr::inner_join(a, b[, c(key, count_cols)], by = key,
                                suffix = c("", ".part"))
    for (column in count_cols) {
      paired[[column]] <- paired[[column]] + paired[[paste0(column, ".part")]]
    }
    paired <- paired[, names(df)]
    paired$is_district_part <- FALSE
    paired$is_rollup <- TRUE
    df <- dplyr::bind_rows(df, paired)
  }
  df
}

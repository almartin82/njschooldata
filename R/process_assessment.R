# ==============================================================================
# Assessment Data Processing Functions
# ==============================================================================
#
# This file contains functions for processing raw assessment data (PARCC,
# NJSLA, NJASK, HSPA, GEPA) into clean, standardized formats.
#
# ==============================================================================

# -----------------------------------------------------------------------------
# Legacy Assessment Processing (NJASK, HSPA, GEPA)
# -----------------------------------------------------------------------------

#' Process a NJ assessment file
#'
#' Does cleanup of the raw assessment file, primarily ensuring that
#' columns tagged as 'one implied' are displayed correctly.
#'
#' @param df A raw NJASK, HSPA, or GEPA data frame (eg output of `get_raw_njask`)
#' @param layout Which layout file to use to determine which columns are one implied
#' decimal.
#' @return Processed assessment data frame
#' @keywords internal
process_nj_assess <- function(df, layout) {
  # Build a mask
  mask <- layout$comments == "One implied decimal"

  # Make sure df is data frame (not dplyr data frame) so that normal subsetting
  df <- as.data.frame(df)

  # read_fwf already removes record terminators and parses numeric fields.
  # Running gsub on the last field coerces even an all-NA numeric column to
  # character, which makes HSPA's final science block impossible to bind.

  # Put some columns aside
  ignore <- df[, !mask]

  implied_decimal_fix <- function(x) {
    # Parse whole cells: suppression/range/text tokens must never turn into
    # numbers by stripping their non-digits (e.g. '<5' must not become 5).
    x <- suppressWarnings(as.numeric(x))
    x / 10
  }

  # Process the columns that have an implied decimal
  processed <- df[, mask] %>%
    dplyr::mutate(dplyr::across(dplyr::everything(), implied_decimal_fix))

  # Put back together
  final <- cbind(ignore, processed)

  # Grade should be numeric
  if (c("Grade", "Grade_Level") %in% names(final) %>% any()) {
    grade_mask <- grepl("(Grade|Grade_Level)", names(final))
    names(final)[grade_mask] <- "Grade"
    final$Grade <- as.integer(final$Grade)

    # Also change in the original
    grade_orig <- grepl("(Grade|Grade_Level)", names(df))
    names(df)[grade_orig] <- "Grade"
  }

  # Reorder and return
  final %>%
    dplyr::select(dplyr::one_of(names(df)))
}


# -----------------------------------------------------------------------------
# PARCC/NJSLA Processing
# -----------------------------------------------------------------------------

#' PARCC column order
#'
#' Puts PARCC dataframe columns in coherent order.
#'
#' @param df Tidied PARCC dataframe. Called as final step in fetch_parcc when tidy=TRUE.
#' @return PARCC df with columns in coherent order
#' @keywords internal
parcc_column_order <- function(df) {
  df %>%
    dplyr::select(
      testing_year,
      assess_name,
      dplyr::any_of("assessment_era"),
      test_name,
      grade,
      county_id, county_name,
      district_id, district_name,
      school_id, school_name,
      dplyr::any_of("dfg"),
      subgroup, subgroup_type,
      number_enrolled, number_not_tested,
      number_of_valid_scale_scores,
      scale_score_mean,
      pct_l1, pct_l2, pct_l3, pct_l4, pct_l5, proficient_above,
      num_l1, num_l2, num_l3, num_l4, num_l5,
      # value_source is absent on rows that came through parcc_aggregate_calcs()
      # (an already-derived roll-up, not a same-cell conversion), hence one_of().
      dplyr::one_of("value_source"),
      dplyr::any_of("suppressed"),
      dplyr::any_of(c("number_enrolled_token", "number_enrolled_status",
                      "number_not_tested_token", "number_not_tested_status",
                      "scale_score_mean_token", "scale_score_mean_status")),
      dplyr::one_of("n_charter_rows", "n_schools", "tests", "districts", "schools"),
      is_state, is_dfg,
      is_district, is_school, is_charter,
      is_charter_sector,
      is_allpublic
    )
}


#' Process a raw PARCC data file
#'
#' All the logic needed to clean up the raw PARCC files.
#'
#' @param parcc_file Output of get_raw_parcc
#' @param end_year A school year. end_year is the end of the academic year - eg 2014-15
#' school year is end_year 2015. Valid values are 2015-2019 and 2022-2026.
#' @param grade Integer or character specifying grade level
#' @param subj PARCC subject. c('ela', 'math', or 'science')
#' @return A tbl_df / data frame
#' @keywords internal
process_parcc <- function(parcc_file, end_year, grade, subj) {

  subj <- tolower(subj)
  suppressed <- attr(parcc_file, "suppressed")
  printed <- attr(parcc_file, "printed_measures", exact = TRUE)
  attr(parcc_file, "printed_measures") <- NULL

  # Different assessment types have different performance levels:
  # - NJGPA: 2 levels (L1-L2) - pass/fail for graduation

  # - Science: 4 levels (L1-L4)
  # - ELA/Math: 5 levels (L1-L5)
  is_science <- subj == "science"
  is_njgpa <- grade == "GP"

  if (is_njgpa) {
    # NJGPA has only 2 performance levels (L1=not proficient, L2=proficient)
    # Column structure similar to Science (no DFG).
    # NOTE the column order: in the raw NJGPA files (verified 2022-2025) the
    # 7th column ("Subgroup") holds the CATEGORY (Total / Race/Ethnicity /
    # Gender / Subgroup) and the 8th column ("Subgroup Type") holds the actual
    # student group (All Students / White / Female / ...). We name them so that
    # `subgroup` always carries the student group, matching the ELA/Math files.
    parcc_name_vector <- c(
      "county_code", "county_name",
      "district_code", "district_name",
      "school_code", "school_name",
      "subgroup_type", "subgroup",
      "number_enrolled", "number_not_tested", "number_of_valid_scale_scores",
      "scale_score_mean", "pct_l1", "pct_l2"
    )
    names(parcc_file) <- parcc_name_vector
  } else if (is_science) {
    # Science files have different column structure.
    # Same raw column order as NJGPA (verified 2019-2025): 7th column is the
    # category, 8th column is the actual student group; name them so
    # `subgroup` carries the student group, matching the ELA/Math files.
    parcc_name_vector <- c(
      "county_code", "county_name",
      "district_code", "district_name",
      "school_code", "school_name",
      "subgroup_type", "subgroup",
      "number_enrolled", "number_not_tested", "number_of_valid_scale_scores",
      "scale_score_mean", "pct_l1", "pct_l2", "pct_l3", "pct_l4"
    )
    names(parcc_file) <- parcc_name_vector
  } else {
    parcc_name_vector <- c(
      "county_code", "county_name",
      "district_code", "district_name",
      "school_code", "school_name",
      "dfg",
      "subgroup_type", "subgroup",
      "number_enrolled", "number_not_tested", "number_of_valid_scale_scores",
      "scale_score_mean", "pct_l1", "pct_l2", "pct_l3",
      "pct_l4", "pct_l5"
    )

    # NJSLA (2019+) dropped DFG column
    if (end_year >= 2019) {
      names(parcc_file) <- parcc_name_vector[c(1:6, 8:18)]
    } else {
      names(parcc_file) <- parcc_name_vector
    }
  }

  if (!is.null(suppressed)) parcc_file$suppressed <- suppressed

  # Make some numeric
  if (!is.null(printed)) {
    if (nrow(printed) != nrow(parcc_file)) stop("Misaligned spring measure cells")
    for (field in names(printed)) parcc_file[[field]] <- printed[[field]]
  }
  parcc_file <- .assessment_printed_cells(
    parcc_file, c("number_enrolled", "number_not_tested", "scale_score_mean")
  )
  parcc_file$number_of_valid_scale_scores <- as.numeric(parcc_file$number_of_valid_scale_scores)
  parcc_file$pct_l1 <- as.numeric(parcc_file$pct_l1)
  parcc_file$pct_l2 <- as.numeric(parcc_file$pct_l2)

  # Handle pct_l3, pct_l4, pct_l5 based on assessment type
  # NJGPA: only L1-L2, Science: L1-L4, ELA/Math: L1-L5
  if (is_njgpa) {
    parcc_file$pct_l3 <- NA_real_
    parcc_file$pct_l4 <- NA_real_
    parcc_file$pct_l5 <- NA_real_
  } else if (is_science) {
    parcc_file$pct_l3 <- as.numeric(parcc_file$pct_l3)
    parcc_file$pct_l4 <- as.numeric(parcc_file$pct_l4)
    parcc_file$pct_l5 <- NA_real_
  } else {
    parcc_file$pct_l3 <- as.numeric(parcc_file$pct_l3)
    parcc_file$pct_l4 <- as.numeric(parcc_file$pct_l4)
    parcc_file$pct_l5 <- as.numeric(parcc_file$pct_l5)
  }

  # New columns
  parcc_file$testing_year <- end_year
  # Set assess_name based on assessment type
  if (is_njgpa) {
    parcc_file$assess_name <- "NJGPA"
  } else {
    parcc_file$assess_name <- ifelse(end_year >= 2019, "NJSLA", "PARCC")
  }
  # Preserve the published scores. 2026 ELA/math and NJGPA use new scales;
  # the existing assess_name stays stable while this additive field separates eras.
  parcc_file$assessment_era <- if (is_science) {
    "NJSLA-S"
  } else if (end_year >= 2026) {
    paste0(parcc_file$assess_name, "-2026")
  } else if (is_njgpa) {
    "NJGPA-2022-2025"
  } else if (end_year >= 2019) {
    "NJSLA-2019-2025"
  } else {
    "PARCC-2015-2018"
  }
  parcc_file$grade <- as.character(grade)
  parcc_file$test_name <- subj

  # Calculate proficient_above
  # For NJGPA: L2 (L2 = proficient, only 2 levels)
  # For Science: L3 + L4 (proficient = L3, advanced = L4)
  # For ELA/Math: L4 + L5 (proficient = L4, advanced = L5)
  if (is_njgpa) {
    parcc_file <- parcc_file %>%
      dplyr::mutate(
        proficient_above = ifelse(
          is.finite(pct_l2),
          pct_l2,
          NA_real_
        )
      )
  } else if (is_science) {
    parcc_file <- parcc_file %>%
      dplyr::mutate(
        proficient_above = ifelse(
          is.finite(pct_l3) & is.finite(pct_l4),
          pct_l3 + pct_l4,
          NA_real_
        )
      )
  } else {
    parcc_file <- parcc_file %>%
      dplyr::mutate(
        proficient_above = ifelse(
          is.finite(pct_l4) & is.finite(pct_l5),
          pct_l4 + pct_l5,
          NA_real_
        )
      )
  }

  # Remove random NA row that has the year and grade only
  parcc_file <- parcc_file %>% dplyr::filter(!is.na(county_code))

  # Remove footer/garbage rows (Excel footnotes that got included as data)
  parcc_file <- parcc_file %>%
    dplyr::filter(
      !grepl("suppressed|end of worksheet", county_code, ignore.case = TRUE)
    )

  # Tag subsets
  parcc_file$is_dfg <- toupper(parcc_file$county_code) == "DFG"
  parcc_file <- parcc_file %>%
    dplyr::rename(
      county_id = county_code,
      district_id = district_code,
      school_id = school_code
    )
  parcc_file <- assign_entity_flags(
    parcc_file,
    district_school_ids = character(0),
    recognize_state_label = TRUE,
    na_school_is_district = TRUE
  )
  # District Factor Group summary rows, "DFG Not Designated" included, are
  # statewide groups. That one prints its label in the district column.
  parcc_file$is_district <- parcc_file$is_district & !parcc_file$is_dfg

  # Normalize state-level records to use standard codes
  # ID-SOURCE: NJDOE enrollment file STAT_ENR.CSV (enrollment_0405.zip, SY2004-05
  #   doedata release), COUNTY / DISTRICT / SCHOOL fields: the statewide rows are
  #   published as "99-NEW JERSEY", "9999-STATE TOTAL", "999-STATE TOTAL" (33
  #   rows carrying all three together). Corroborated in the graduation domain by
  #   NJDOE's legacy STAT_GRD.CSV (grd06, grd09: "99-NEW JERSEY","9999-NEW
  #   JERSEY","999-STATE TOTAL", 10 rows each), grd10 grd.xls (CO CODE 99 / DIST
  #   CODE 9999 / SCH CODE 999) and the ACGR / Cohort series 2011-2025.
  # LIMITATION: the PARCC/NJSLA workbooks this function parses do NOT print
  #   these codes. Verified in ELA04.xlsx (Spring 2015 PARCC) and
  #   ELA04_NJSLA_DATA_2023-24.xlsx: the statewide rows carry the literal
  #   "STATE"/"State" in COUNTY CODE with District Code and School Code blank,
  #   and no "99"/"9999"/"999" appears in any id column of either file. So the
  #   substituted codes are certified from NJDOE's own enrollment and graduation
  #   publications -- the same agency's same CDS scheme -- and not from the
  #   assessment file itself. is_state is decided upstream by
  #   assign_entity_flags(recognize_state_label = TRUE) reading that published
  #   "State" label, so no row is classified statewide on the strength of a code
  #   this line writes.
  parcc_file <- parcc_file %>%
    dplyr::mutate(
      # ID-SOURCE: NJDOE COUNTY field -- "99" is NJDOE's published statewide
      #   county code (evidence and limitation in the block above this mutate).
      county_id = ifelse(is_state, "99", county_id),
      # ID-SOURCE: NJDOE DISTRICT field -- "9999" is NJDOE's published statewide
      #   district code (evidence and limitation in the block above this mutate).
      district_id = ifelse(is_state, "9999", district_id),
      # ID-SOURCE: NJDOE SCHOOL field -- "999" is NJDOE's published statewide /
      #   district-total school code (evidence in the block above this mutate).
      school_id = ifelse(is_state, "999", school_id)
    )

  # Level counts
  parcc_file <- parcc_perf_level_counts(parcc_file)

  # Column order
  parcc_column_order(parcc_file)
}


#' Tidy PARCC subgroup names
#'
#' Standardizes subgroup names across years.
#'
#' @param sv Subgroup column from PARCC data file
#' @return Character vector with consistent subgroup names
#' @export
tidy_parcc_subgroup <- function(sv) {

  # 2018 is all proper case
  sv <- toupper(sv)

  sv <- gsub("ALL STUDENTS", "total_population", sv, fixed = TRUE)

  sv <- gsub("WHITE", "white", sv, fixed = TRUE)
  # 2024-25 files spell out "Black or African American"; map the longer label
  # first so the "AFRICAN AMERICAN" replacement below cannot mangle it.
  sv <- gsub("BLACK OR AFRICAN AMERICAN", "black", sv, fixed = TRUE)
  sv <- gsub("AFRICAN AMERICAN", "black", sv, fixed = TRUE)
  sv <- gsub("ASIAN", "asian", sv, fixed = TRUE)
  sv <- gsub("HISPANIC", "hispanic", sv, fixed = TRUE)
  sv <- gsub(
    "NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER|NATIVE HAWAIIAN", "pacific_islander",
    sv, fixed = FALSE
  )
  sv <- gsub("AMERICAN INDIAN", "american_indian", sv, fixed = TRUE)
  sv <- gsub("OTHER", "other", sv, fixed = TRUE)
  # 2025-26 files: "Pacific Islander" was "Native Hawaiian" and "Multi-Racial"
  # was "Other" through 2024-25.
  sv <- gsub("PACIFIC ISLANDER", "pacific_islander", sv, fixed = TRUE)
  sv <- gsub("MULTI-RACIAL", "other", sv, fixed = TRUE)

  sv <- gsub("FEMALE", "female", sv, fixed = TRUE)
  sv <- gsub("MALE", "male", sv, fixed = TRUE)

  sv <- gsub(
    "STUDENTS WITH DISABLITIES|STUDENTS WITH DISABILITIES", "special_education",
    sv, fixed = FALSE
  )
  sv <- gsub("SE ACCOMMODATION", "sped_accomodations", sv, fixed = TRUE)

  sv <- gsub("ECONOMICALLY DISADVANTAGED", "ed", sv, fixed = TRUE)
  sv <- gsub(
    "NON ECON. DISADVANTAGED|NON-ECON. DISADVANTAGED", "non_ed", sv, fixed = FALSE
  )

  sv <- gsub("ENGLISH LANGUAGE LEARNERS", "lep_current_former", sv, fixed = TRUE)
  # The spring 2019 science files print "English Learners".
  sv <- gsub("ENGLISH LEARNERS", "lep_current_former", sv, fixed = TRUE)
  sv <- gsub("CURRENT - ELL", "lep_current", sv, fixed = TRUE)
  sv <- gsub("FORMER - ELL", "lep_former", sv, fixed = TRUE)

  # 2024-25 files renamed English Language Learners to Multilingual Learners;
  # same population, same standardized tokens.
  sv <- gsub("MULTILINGUAL LEARNERS", "lep_current_former", sv, fixed = TRUE)
  sv <- gsub("CURRENT - ML", "lep_current", sv, fixed = TRUE)
  sv <- gsub("FORMER - ML", "lep_former", sv, fixed = TRUE)
  # 2025-26 files. Their "Multilingual Learner (ML) - Yes/No", "IEP - Yes/No",
  # "504" and "Declined-To-Report" groups were not printed before, so they have
  # no earlier name and stay as printed.
  sv <- gsub("CURRENT - NJML", "lep_current", sv, fixed = TRUE)
  sv <- gsub("FORMER - NJML", "lep_former", sv, fixed = TRUE)

  # Gender category added in 2022+ files.
  sv <- gsub("NON-BINARY/UNDESIGNATED", "nonbinary_undesignated", sv, fixed = TRUE)

  sv <- gsub("GRADE - other", "grade_other", sv, fixed = TRUE)
  sv <- gsub("GRADE - 06", "grade_06", sv, fixed = TRUE)
  sv <- gsub("GRADE - 07", "grade_07", sv, fixed = TRUE)
  sv <- gsub("GRADE - 08", "grade_08", sv, fixed = TRUE)
  sv <- gsub("GRADE - 09", "grade_09", sv, fixed = TRUE)
  sv <- gsub("GRADE - 10", "grade_10", sv, fixed = TRUE)
  sv <- gsub("GRADE - 11", "grade_11", sv, fixed = TRUE)
  sv <- gsub("GRADE - 12", "grade_12", sv, fixed = TRUE)

  sv
}

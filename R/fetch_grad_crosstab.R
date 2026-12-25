# ==============================================================================
# Graduation rates cross-tabulated by student group
# ==============================================================================

.nj_grad_crosstab_files <- c(
  `2019` = "Cohort2019_4-YearAndCohort2018_5-YearGraduationRates-Cross-TabulatedByStudentGroup.xlsx",
  `2020` = "Cohort2020_4-YearAndCohort2019_5-YearGraduationRates_Cross-TabulatedByStudentGroup.xlsx",
  `2021` = "Cohort2021_4-Year_and_Cohort2020_5-Year_GraduationRates_Cross-Tabulated_by_StudentGroup.xlsx",
  `2022` = "Cohort2022_4Year_Cohort2021_5Year_GraduationRates_CrossTabulatedbystudentgroup.xlsx",
  `2023` = "Cohort2023_4Year_Cohort2022_5Year_GraduationRates_CrossTabulatedbystudentgroup.xlsx",
  `2024` = "Cohort2024_4Year_Cohort2023_5Year_GraduationRates_CrossTabulatedbystudentgroup.xlsx",
  `2025` = paste0("Cohort2025_4year_Cohort2024_5year_Cohort2023_6year_Graduation_Rates_",
                  "CrossTabulated_by_Student_Group.xlsx")
)

# The workbook that holds a class at 4, 5 or 6 years is named for the class
# finishing four years in the same release.
.nj_grad_crosstab_years <- list(`4` = 2019:2025, `5` = 2018:2024, `6` = 2023L)

.nj_grad_crosstab_url <- function(end_year, cohort_years) {
  paste0("https://www.nj.gov/education/spr/adddata/doc/acgrdocs/",
         .nj_grad_crosstab_files[[as.character(end_year + cohort_years - 4L)]])
}

.nj_grad_crosstab_groups <- c(
  "all students" = "all", "female" = "female", "male" = "male",
  "non-binary/undesignated" = "non-binary", "non-binary/undesignated gender" = "non-binary",
  "non-binary" = "non-binary",
  "american indian or alaska native" = "american indian",
  "asian, native hawaiian, or pacific islander" = "asian",
  "black or african american" = "black", "hispanic" = "hispanic",
  "hispanic or latino" = "hispanic", "hispanic/latino" = "hispanic",
  "two or more races" = "multiracial", "white" = "white", "missing" = "missing",
  "english learners" = "limited english proficiency",
  "multilingual learners" = "limited english proficiency",
  "non-english learners" = "not limited english proficiency",
  "non-multilingual learners" = "not limited english proficiency",
  "students with disabilities" = "students with disabilities",
  "students without disabilities" = "students without disabilities"
)

.nj_grad_crosstab_group <- function(x) {
  label <- tolower(gsub("[[:space:]]+", " ", trimws(x)))
  out <- unname(.nj_grad_crosstab_groups[label])
  if (anyNA(out)) {
    stop("Unrecognized student group: ",
         paste(unique(x[is.na(out)]), collapse = ", "), call. = FALSE)
  }
  out
}

# Printed rates arrive as "82.3%", as 82.3, or (class of 2021 at four years,
# 2020 at five, 2023 at four and 2022 at five) as the fraction behind the
# percent format. A cell with no "%" takes the scale of its own sheet.
.nj_grad_crosstab_rate <- function(token) {
  text <- trimws(token)
  percent <- grepl("^[0-9.]+%$", text)
  plain <- grepl("^[0-9.]+(E-?[0-9]+)?$", text)
  out <- rep(NA_real_, length(text))
  out[percent] <- as.numeric(sub("%", "", text[percent], fixed = TRUE)) / 100
  if (any(plain)) {
    value <- as.numeric(text[plain])
    out[plain] <- if (max(value) <= 1) value else value / 100
  }
  if (any(out < 0 | out > 1, na.rm = TRUE)) {
    stop("A cross-tabulated graduation rate is outside 0 to 100 percent.", call. = FALSE)
  }
  out
}

.parse_grad_crosstab <- function(path, end_year, cohort_years) {
  sheet <- paste0("Cohort ", end_year, " ", cohort_years, "-Year")
  if (!sheet %in% readxl::excel_sheets(path)) {
    stop("The workbook has no '", sheet, "' sheet.", call. = FALSE)
  }
  header <- if (end_year + cohort_years - 4L <= 2020L) 4L else 7L
  # Some sheets are padded with empty rows to the end of the grid.
  last <- header + 300000L
  raw <- readxl::read_excel(
    path, sheet = sheet, col_types = "text", .name_repair = "minimal",
    range = readxl::cell_limits(c(header, 1L), c(last, 14L))
  )
  raw <- raw[, nzchar(names(raw)) & !is.na(names(raw)), drop = FALSE]
  if (!is.na(raw[[1L]][nrow(raw)])) {
    stop("The '", sheet, "' sheet is longer than expected.", call. = FALSE)
  }
  raw <- raw[!is.na(raw[[2L]]), , drop = FALSE]
  names(raw) <- tolower(gsub("[^A-Za-z]+", "_", names(raw)))
  pick <- function(pattern) {
    hit <- grep(pattern, names(raw), value = TRUE)
    if (length(hit) > 1L) stop("Ambiguous column: ", pattern, call. = FALSE)
    if (length(hit)) raw[[hit]] else rep(NA_character_, nrow(raw))
  }
  out <- tibble::tibble(
    end_year = end_year,
    county_id = raw$county_code, county_name = raw$county_name,
    district_id = raw$district_code, district_name = raw$district_name,
    school_id = raw$school_code, school_name = raw$school_name,
    cohort_years = as.integer(cohort_years),
    gender = .nj_grad_crosstab_group(raw$gender),
    race_ethnicity = .nj_grad_crosstab_group(raw$race_ethnicity),
    lep_status = .nj_grad_crosstab_group(pick("learner_status$")),
    disability_status = .nj_grad_crosstab_group(raw$disability_status),
    grad_rate_token = pick("year_(state_)?graduation_rate$"),
    grad_rate_federal_token = pick("federal_graduation_rate$"),
    cohort_count = pick("cohort_count$"),
    graduated_count = pick("graduates_count$")
  )
  groups <- as.matrix(out[c("gender", "race_ethnicity", "lep_status", "disability_status")])
  crossed <- rowSums(groups != "all")
  only <- groups[cbind(seq_len(nrow(groups)), max.col(groups != "all", ties.method = "first"))]
  out$subgroup <- ifelse(crossed == 0L, "total population",
                         ifelse(crossed == 1L, only, NA_character_))
  out$grad_rate <- .nj_grad_crosstab_rate(out$grad_rate_token)
  out$grad_rate_federal <- .nj_grad_crosstab_rate(out$grad_rate_federal_token)
  count <- function(x) {
    x[!grepl("^[0-9]+$", x)] <- NA_character_
    as.numeric(x)
  }
  out$cohort_count <- count(out$cohort_count)
  out$graduated_count <- count(out$graduated_count)
  out <- assign_entity_flags(out)
  level <- tolower(raw$school_district_or_state)
  printed <- ifelse(out$is_state, "state", ifelse(out$is_district, "district", "school"))
  if (!identical(level, printed)) {
    stop("School, district and state labels disagree with the codes.", call. = FALSE)
  }
  dplyr::select(
    out, end_year, county_id, county_name, district_id, district_name,
    school_id, school_name, cohort_years, subgroup, gender, race_ethnicity,
    lep_status, disability_status, grad_rate, grad_rate_federal,
    cohort_count, graduated_count, grad_rate_token, grad_rate_federal_token,
    is_state, is_county, is_district, is_school,
    is_charter, is_charter_sector, is_allpublic
  )
}

#' Graduation rates cross-tabulated by student group
#'
#' Four-, five- and six-year adjusted cohort graduation rates for every school,
#' district and the state, by gender, race and ethnicity, English learner status
#' and disability status, alone and in combination (for example Hispanic female
#' students with disabilities).
#'
#' `end_year` is the class: the school year in which the class was due to finish
#' four years of high school. `fetch_grad_rate_crosstab(2023, cohort_years = 6)`
#' is the class of 2022-23 measured after six years, in summer 2025. This differs
#' from [fetch_6yr_grad_rate()], [fetch_spr_grad_cohort()] and
#' [fetch_spr_fed_grad()], where `end_year` is the year of the report.
#'
#' NJDOE prints two rates from the class of 2021 at four years and the class of
#' 2020 at five years. The state rate counts every student who earned a
#' state-endorsed diploma. The federal rate leaves out graduates with
#' disabilities who did not meet the assessment, course or attendance
#' requirements because of an exemption in their education plan.
#'
#' @param end_year Class year. 2019 to 2025 for four years, 2018 to 2024 for
#'   five, 2023 for six.
#' @param cohort_years Years since the class started grade 9: 4, 5 or 6.
#'
#' @return A data frame with one row per entity and combination of groups.
#'   `gender`, `race_ethnicity`, `lep_status` and `disability_status` are `"all"`
#'   where the row does not split on them. `subgroup` holds the package's usual
#'   group name when the row splits on at most one of them, and is `NA` for a
#'   combination. `grad_rate` (state) and `grad_rate_federal` are fractions from
#'   0 to 1; the printed cells are kept in the `_token` columns. `"*"`
#'   (suppressed), `"N"` (no data) and `"<10%"` have a missing rate.
#'   `cohort_count` and `graduated_count` are printed for the class of 2019 at
#'   four years and 2018 at five years only.
#' @export
#'
#' @examples
#' \dontrun{
#' class_2025 <- fetch_grad_rate_crosstab(2025)
#'
#' # Usual single groups, statewide
#' class_2025 %>%
#'   dplyr::filter(is_state, !is.na(subgroup)) %>%
#'   dplyr::select(subgroup, grad_rate, grad_rate_federal)
#'
#' # The class of 2023 after six years
#' fetch_grad_rate_crosstab(2023, cohort_years = 6)
#' }
fetch_grad_rate_crosstab <- function(end_year, cohort_years = 4) {
  if (length(cohort_years) != 1L || !cohort_years %in% 4:6) {
    stop("cohort_years must be 4, 5 or 6.", call. = FALSE)
  }
  cohort_years <- as.integer(cohort_years)
  years <- .nj_grad_crosstab_years[[as.character(cohort_years)]]
  if (length(end_year) != 1L || !end_year %in% years) {
    stop("Cross-tabulated ", cohort_years, "-year graduation rates are published ",
         "for the class of ", paste(years, collapse = ", "), ".", call. = FALSE)
  }
  end_year <- as.integer(end_year)
  result <- download_source(.nj_grad_crosstab_url(end_year, cohort_years),
                            source_type = "xlsx", timeout = 1200)
  path <- source_result_data(result)
  on.exit(.release_source_result(result), add = TRUE)
  attach_source_results(
    .parse_grad_crosstab(path, end_year, cohort_years),
    source_result_record(result, "graduation_crosstab", end_year,
                         paste0(cohort_years, "-year"))
  )
}

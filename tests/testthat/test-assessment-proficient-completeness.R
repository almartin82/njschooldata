test_that("proficiency requires every published level in the sum", {
  local_nj_offline_transport()
  original <- get_raw_sla_result

  for (subject in c("ela", "science")) {
    grade <- if (subject == "ela") 3 else 5
    file <- if (subject == "ela") "ELA03_NJSLA_DATA_2025_26.xlsx" else
      "SC05_NJSLA_DATA_2025_26.xlsx"
    fixture <- test_path("fixtures", "assessment-2026", file)
    raw <- .parse_assessment_workbook(fixture, 2L)
    levels <- if (subject == "ela") c(16L, 17L) else c(15L, 16L)
    row <- which(!is.na(raw[[5L]]) & raw[[8L]] == "All Students" &
                   !is.na(raw[[levels[1L]]]) & !is.na(raw[[levels[2L]]]))[1L]
    expect_false(is.na(row))
    expected <- sum(as.numeric(raw[[levels[1L]]][row]),
                    as.numeric(raw[[levels[2L]]][row]))
    missing_level <- NULL
    request <- function(url, dest, timeout) {
      file.copy(fixture, dest, overwrite = TRUE)
      list(status_code = 200L, final_url = url,
           content_type = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet")
    }
    raw_result <- function(end_year, grade_or_subj, subj, ...) {
      result <- original(end_year, grade_or_subj, subj, ...)
      if (!is.null(missing_level)) result$data[[missing_level]][row] <- NA_character_
      result
    }
    local_mocked_bindings(.default_source_request = request,
                          get_raw_sla_result = raw_result, .package = "njschooldata")
    select_row <- function(out) {
      out[out$is_school & out$district_id == raw[[3L]][row] &
            out$school_id == raw[[5L]][row] & out$subgroup == raw[[8L]][row], ]
    }
    complete <- select_row(suppressWarnings(fetch_parcc(2026, grade, subject)))
    expect_equal(nrow(complete), 1L)
    expect_equal(complete$proficient_above, expected)
    for (i in seq_along(levels)) {
      missing_level <- levels[i]
      masked <- select_row(suppressWarnings(fetch_parcc(2026, grade, subject)))
      expect_equal(nrow(masked), 1L)
      expect_true(is.na(masked[[paste0("pct_l", if (subject == "ela") 3L + i else 2L + i)]]))
      expect_true(is.na(masked$proficient_above))
    }
  }
})

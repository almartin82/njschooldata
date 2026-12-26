# Every row and cell of the held spring 2026 NJSLA science workbooks, compared with
# what the package serves. Rows and tested students by level were counted from
# the workbooks with a separate spreadsheet reader; they add over all groups.
test_that("every spring 2026 NJSLA science cell equals the state's printed cell", {
  local_nj_offline_transport()
  totals <- expect_2026_files(data.frame(
    subject = "science", grade = c(5, 8, 11),
    file = sprintf("njsla/SC%02d_NJSLA", c(5, 8, 11))
  ))
  expect_equal(unname(totals[, "state"]), c(72, 1852976))
  expect_equal(unname(totals[, "district"]), c(26761, 1850438))
  expect_equal(unname(totals[, "school"]), c(43922, 1811855))
})

test_that("the comparison finds one planted error at any entity", {
  local_nj_offline_transport()
  local_held_files()
  served <- as.data.frame(suppressWarnings(fetch_parcc(2026, "ALG2", "math", tidy = TRUE)))
  printed <- printed_2026(paste0(
    "https://www.nj.gov/education/assessment/results/reports/2526/njsla/",
    "ALG02_NJSLA_DATA_2025_26.xlsx"), 3L, 5L)
  expect_length(printed_differences(served, printed), 0L)
  for (level in c("is_state", "is_district", "is_school")) {
    row <- utils::tail(which(served[[level]] & !is.na(served$pct_l1) &
                               served$pct_l1 != served$pct_l4), 1L)
    rate <- served
    rate$pct_l1[row] <- rate$pct_l1[row] + 1
    bands <- served
    bands[row, c("pct_l1", "pct_l4")] <- bands[row, c("pct_l4", "pct_l1")]
    count <- served
    count$number_of_valid_scale_scores[row] <- count$number_of_valid_scale_scores[row] + 1
    masked <- served
    masked$scale_score_mean[row] <- NA
    for (planted in list(rate, bands, count, masked, served[-row, ])) {
      expect_gt(length(printed_differences(planted, printed)), 0L)
    }
    swapped <- served
    pair <- which(served[[level]] & served$subgroup %in% c("white", "black"))
    swapped$subgroup[pair] <- ifelse(served$subgroup[pair] == "white", "black", "white")
    expect_match(printed_differences(swapped, printed), "subgroup")
  }
})

# Every row and cell of the held spring 2026 NJSLA mathematics (grades 3 to 8) workbooks, compared with
# what the package serves. Rows and tested students by level were counted from
# the workbooks with a separate spreadsheet reader; they add over all groups.
test_that("every spring 2026 NJSLA mathematics (grades 3 to 8) cell equals the state's printed cell", {
  local_nj_offline_transport()
  totals <- expect_2026_files(data.frame(
    subject = "math", grade = 3:8, file = sprintf("njsla/MAT%02d_NJSLA", 3:8)
  ))
  expect_equal(unname(totals[, "state"]), c(144, 3447413))
  expect_equal(unname(totals[, "district"]), c(61157, 3497195))
  expect_equal(unname(totals[, "school"]), c(111670, 3398186))
})

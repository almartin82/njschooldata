# Every row and cell of the held spring 2026 NJSLA ELA workbooks, compared with
# what the package serves. Rows and tested students by level were counted from
# the workbooks with a separate spreadsheet reader; they add over all groups.
test_that("every spring 2026 NJSLA ELA cell equals the state's printed cell", {
  local_nj_offline_transport()
  totals <- expect_2026_files(data.frame(
    subject = "ela", grade = 3:9, file = sprintf("njsla/ELA%02d_NJSLA", 3:9)
  ))
  expect_equal(unname(totals[, "state"]), c(168, 4304383))
  expect_equal(unname(totals[, "district"]), c(68033, 4346737))
  expect_equal(unname(totals[, "school"]), c(121127, 4244368))
})

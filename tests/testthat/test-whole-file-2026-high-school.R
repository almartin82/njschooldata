# Every row and cell of the held spring 2026 NJSLA end-of-course and NJGPA workbooks, compared with
# what the package serves. Rows and tested students by level were counted from
# the workbooks with a separate spreadsheet reader; they add over all groups.
test_that("every spring 2026 NJSLA end-of-course and NJGPA cell equals the state's printed cell", {
  local_nj_offline_transport()
  totals <- expect_2026_files(data.frame(
    subject = c("math", "math", "math", "ela", "math"),
    grade = c("ALG1", "GEO", "ALG2", "GP", "GP"),
    file = c(paste0("njsla/", c("ALG01", "GEO01", "ALG02"), "_NJSLA"),
             "njgpa/ELAGP_NJGPA", "njgpa/MATGP_NJGPA")
  ))
  expect_equal(unname(totals[, "state"]), c(133, 2294977))
  expect_equal(unname(totals[, "district"]), c(32543, 2099644))
  expect_equal(unname(totals[, "school"]), c(48105, 2030013))
})

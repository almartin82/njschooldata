test_that("every moved original is verified from the seeded store", {
  local_nj_offline_transport()
  docs <- njschooldata:::.nj_retained_documents()
  expect_length(docs$manifest$artifacts, 13L)
  for (a in docs$manifest$artifacts) {
    expect_identical(a$storage$backend, "github_pages")
    njschooldata:::.nj_with_retained(a$artifact_id, function(path) {
      expect_equal(file.info(path)$size, a$byte_length, info = a$artifact_id)
      expect_identical(njschooldata:::.source_digest(path), a$sha256,
                       info = a$artifact_id)
    })
  }
})

test_that("moved originals refuse missing, truncated and same-size changed bytes", {
  local_nj_offline_transport()
  docs <- njschooldata:::.nj_retained_documents()
  for (a in docs$manifest$artifacts) local({
    bytes <- njschooldata:::.nj_with_retained(a$artifact_id, function(path) {
      readBin(path, "raw", n = file.info(path)$size)
    })
    root <- withr::local_tempdir()
    withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = root,
                        NJSCHOOLDATA_OFFLINE = "true")
    njschooldata:::.historical_store(root, TRUE)
    read <- function() njschooldata:::.nj_with_retained(a$artifact_id, identity)
    expect_error(read(), class = "historical_cold_offline_error")
    path <- file.path(root, "blobs", a$sha256)
    writeBin(bytes[-length(bytes)], path)
    expect_error(read(), class = "historical_integrity_error")
    bad <- bytes
    bad[1L] <- as.raw(bitwXor(as.integer(bad[1L]), 1L))
    writeBin(bad, path)
    expect_error(read(), class = "historical_integrity_error")
  })
})

test_that("missing moved-source registration stays fatal", {
  local_nj_offline_transport()
  docs <- njschooldata:::.nj_retained_documents()
  docs$manifest$artifacts <- docs$manifest$artifacts[-1L]
  local_mocked_bindings(.nj_retained_documents = function() docs,
                        .package = "njschooldata")
  expect_error(fetch_sped(2023), class = "historical_metadata_error")
})

test_that("a missing shipped binding cannot fall through to another transport", {
  local_nj_offline_transport()
  artifacts <- njschooldata:::.nj_shipped_artifacts()
  local_mocked_bindings(.nj_shipped_artifacts = function() artifacts[-1L],
                        .package = "njschooldata")
  expect_error(fetch_sped(2023), class = "historical_metadata_error")
})

test_that("coverage modes require every requested source URL", {
  local_nj_offline_transport()
  held <- .nj_held_source_urls()
  coverage <- .nj_available_years_coverage()
  for (i in seq_len(nrow(coverage))) {
    cell <- coverage[i, ]
    urls <- .nj_year_source_urls(cell$type, cell$end_year, held)
    expect_gt(length(urls), 0L, label = paste(cell$type, cell$end_year))
    if (cell$mode == "package") {
      expect_true(all(urls %in% held), info = paste(cell$type, cell$end_year))
    } else {
      expect_true(any(!urls %in% held), info = paste(cell$type, cell$end_year))
    }
  }
  # Runtime transport opt-outs must not change the installed catalogue.
  withr::local_options(njschooldata.release_sources = FALSE)
  expect_identical(.nj_available_years_coverage(), coverage)
})

test_that("removing one manifest binding changes a held cell to live", {
  local_nj_offline_transport()
  held <- .nj_held_source_urls()
  url <- ell_enr_zip_url(2026L)
  expect_true(url %in% held)
  local_mocked_bindings(.nj_held_source_urls = function() setdiff(held, url),
                        .package = "njschooldata")
  coverage <- .nj_available_years_coverage()
  expect_identical(coverage$mode[coverage$type == "ell" & coverage$end_year == 2026L], "live")
  expect_identical(coverage$mode[coverage$type == "enrollment" & coverage$end_year == 2026L], "live")
  expect_identical(coverage$mode[coverage$type == "sped_share" & coverage$end_year == 2026L], "live")
})

test_that("every package cell parses its verified held sources with transport denied", {
  local_nj_offline_transport()
  skip_if_not(identical(Sys.getenv("NJSCHOOLDATA_HELD_COVERAGE_TESTS"), "true"),
              "Explicit seeded held-source integration run required")
  withr::local_options(njschooldata.release_sources = TRUE)
  withr::local_envvar(c(http_proxy = "http://127.0.0.1:9", https_proxy = "http://127.0.0.1:9",
                        NJSCHOOLDATA_OFFLINE = "true"))
  coverage <- .nj_available_years_coverage()
  coverage <- coverage[coverage$mode == "package", ]
  for (i in seq_len(nrow(coverage))) {
    cell <- coverage[i, ]
    args <- list(cell$end_year)
    fetcher <- get(cell$fetcher, asNamespace("njschooldata"))
    if ("use_cache" %in% names(formals(fetcher))) args$use_cache <- FALSE
    subjects <- if (cell$type == "assessment_njgpa") c("ela", "math") else ""
    for (subject in subjects) {
      if (nzchar(subject)) args$subj <- subject
      out <- do.call(fetcher, args)
      expect_true(is.data.frame(out), info = paste(cell$type, cell$end_year, subject))
      message(paste(cell$type, cell$end_year, subject, nrow(out), "rows"))
      expect_gt(nrow(out), 0L, label = paste(cell$type, cell$end_year, subject))
    }
  }
})

test_that("the 2011 graduation publication is credited to its fetcher year", {
  local_nj_offline_transport()
  withr::local_options(njschooldata.release_sources = TRUE)
  source <- .nj_release_lookup(.graduation_source_descriptor(2011L)$url)
  expect_identical(source$selectors$end_year, "2011")
})

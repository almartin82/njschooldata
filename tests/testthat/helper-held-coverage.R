# Exercise locally available cells through their real fetchers, while recording
# acquisition at the boundary independently of the registry's declarations.
expect_nj_held_cells <- function(types = NULL) {
  # Keep an existing configured source store, or use the shared store rather
  # than the suite's empty parsed-cache directory. Explicit source roots win.
  source_root <- .historical_root(.nj_release_root())
  if (!file.exists(file.path(source_root, "STORE-V1")) &&
      !dir.exists(file.path(source_root, "blobs"))) source_root <- .historical_root()
  withr::local_envvar(STATE_SCHOOLDATA_HISTORICAL_ROOT = source_root)
  withr::local_options(njschooldata.release_sources = TRUE,
                       njschooldata.workbook_cache = FALSE)
  withr::local_envvar(c(http_proxy = "http://127.0.0.1:9", https_proxy = "http://127.0.0.1:9",
                        NJSCHOOLDATA_OFFLINE = "true"))
  cache_enabled <- .njsd_cache$enabled
  withr::defer({ .njsd_cache$enabled <- cache_enabled })
  .njsd_cache$enabled <- FALSE
  coverage <- .nj_available_years_coverage()
  coverage <- coverage[coverage$mode == "package", ]
  if (!is.null(types)) coverage <- coverage[coverage$type %in% types, ]
  root <- .historical_root(.nj_release_root())
  observed <- character()
  observed_ids <- character()
  original_download <- get("download_source", asNamespace("njschooldata"))
  original_package <- get(".package_source", asNamespace("njschooldata"))
  original_landing <- get(".nj_landing_artifact", asNamespace("njschooldata"))
  original_historical <- get("historical_with_assets", asNamespace("njschooldata"))
  waitlist_assets <- .nj_waitlist_artifacts()
  testthat::local_mocked_bindings(
    download_source = function(url, ...) {
      observed <<- c(observed, url)
      original_download(url, ...)
    },
    .package_source = function(url, ...) {
      observed <<- c(observed, url)
      original_package(url, ...)
    },
    .nj_landing_artifact = function(id) {
      observed_ids <<- c(observed_ids, id)
      out <- original_landing(id)
      observed <<- c(observed, out$url)
      out
    },
    historical_with_assets = function(selection, ...) {
      if (selection$function_name %in% c("fetch_pride_waitlist", "fetch_community_paterson_waitlist",
          "fetch_camden_prep_waitlist", "fetch_kipp_cooper_norcross_waitlist")) {
        observed <<- c(observed, vapply(selection$artifacts, `[[`, "", "source_identity"))
      }
      original_historical(selection, ...)
    }, .package = "njschooldata")
  tested <- 0L
  absent <- character()
  for (i in seq_len(nrow(coverage))) {
    cell <- coverage[i, ]
    label <- paste(cell$type, cell$end_year)
    urls <- .nj_year_source_urls(cell$type, cell$end_year)
    # Shipped files are mandatory even on a cold machine. Only an absent
    # release-store blob is a reason to skip; corrupt present bytes must fail.
    shipped <- Filter(function(a) identical(a$lineage$kind, "source"), .nj_shipped_artifacts())
    shipped_urls <- vapply(shipped, function(a) a$source_identity$url, "")
    releases <- if (length(.nj_year_artifact_ids(cell$type, cell$end_year))) list() else
      lapply(setdiff(urls, shipped_urls), .nj_release_lookup)
    releases <- c(releases, Filter(function(a) a$source_identity %in% urls, waitlist_assets))
    missing <- vapply(releases, function(a) !is.null(a) &&
      !file.exists(file.path(root, "blobs", a$sha256)), logical(1))
    if (any(missing)) {
      absent <- c(absent, label)
      next
    }
    observed <- character()
    observed_ids <- character()
    fetcher <- get(cell$fetcher, asNamespace("njschooldata"))
    args <- list(cell$end_year)
    if ("use_cache" %in% names(formals(fetcher))) args$use_cache <- FALSE
    calls <- if (cell$type == "assessment") {
      grid <- .parcc_request_grid()
      grid <- grid[grid$end_year == cell$end_year, ]
      lapply(seq_len(nrow(grid)), function(j) {
        grade <- grid$grade[j]
        if (grepl("^[0-9]+$", grade)) grade <- as.integer(grade)
        c(args, list(grade_or_subj = grade, subj = grid$subject[j]))
      })
    } else if (cell$type == "assessment_legacy") {
      grades <- subset(get_assessment_selectors(), type == "assessment_legacy" &
        end_year == cell$end_year)$grade
      lapply(grades, function(grade) c(args, list(grade = as.integer(grade))))
    } else if (cell$type == "assessment_dlm") {
      subjects <- unique(subset(get_assessment_selectors(), type == "assessment_dlm" & end_year == cell$end_year)$subject)
      lapply(subjects, function(subject) c(args, list(subj = subject)))
    } else if (cell$type == "assessment_njgpa") {
      lapply(c("ela", "math"), function(subject) c(args, list(subj = subject)))
    } else if (cell$type %in% c("pride_waitlist", "community_paterson_waitlist",
        "camden_prep_waitlist", "kipp_cooper_norcross_waitlist")) list(list()) else list(args)
    for (call in calls) {
      out <- do.call(fetcher, call)
      testthat::expect_true(is.data.frame(out), info = label)
      testthat::expect_gt(nrow(out), 0L, label = label)
    }
    testthat::expect_equal(sort(unique(unname(observed))), sort(unname(urls)), info = label)
    testthat::expect_equal(sort(unique(observed_ids)),
      sort(.nj_year_artifact_ids(cell$type, cell$end_year)), info = label)
    tested <- tested + 1L
    message(label, ": parsed; checked requested URLs")
  }
  testthat::expect_gt(tested, 0L, label = "locally held cells exercised")
  if (length(absent)) testthat::skip(paste0(length(absent), " cold-store cells skipped: ",
                                           paste(absent, collapse = ", ")))
}

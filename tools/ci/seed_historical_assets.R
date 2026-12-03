# Explicit GitHub-only preparation, before run_no_egress.sh. No DOE builder.
# Generated in a migrated package from the owning CI template.
args <- commandArgs(trailingOnly = TRUE)
if (!length(args) %in% c(3L, 4L)) stop("usage: seed_historical_assets.R PACKAGE SPEC GROUP [SOURCE_ROOT]")
package <- args[[1L]]
source_root <- if (length(args) == 4L) normalizePath(args[[4L]], mustWork = TRUE) else NULL
if (!is.null(source_root)) {
  description <- file.path(source_root, "DESCRIPTION")
  if (!file.exists(description) ||
      !identical(unname(read.dcf(description, fields = "Package")[1L, 1L]), package))
    stop("source root does not belong to the installed package")
}
config <- jsonlite::fromJSON(args[[2L]], simplifyVector = FALSE)
groups <- Filter(function(x) identical(x$name, args[[3L]]), config$groups)
if (!identical(config$schema_version, "historical-source-seed/v1") || length(groups) != 1L)
  stop("invalid or missing seed group")
group <- groups[[1L]]
root <- Sys.getenv("STATE_SCHOOLDATA_HISTORICAL_ROOT", "")
if (!nzchar(root)) stop("explicit isolated historical source root is required")
namespace <- loadNamespace(package) # loading itself acquires no payloads
select <- get("historical_select", envir = namespace, inherits = FALSE)
validate <- get(".historical_validate", envir = namespace, inherits = FALSE)
contains <- get(".historical_contains", envir = namespace, inherits = FALSE)
warm <- get("historical_cache_warm", envir = namespace, inherits = FALSE)
configure <- get("historical_cache_configure", envir = namespace, inherits = FALSE)
catalogue <- system.file("extdata", "source-contract", "contracts", package = package)
if (!nzchar(catalogue)) stop("installed source catalogue is absent")
catalogues <- new.env(parent = emptyenv())
selections <- lapply(group$requests, function(request) {
  if (!grepl("^[a-z][a-z0-9_-]*$", request$contract_id)) stop("unsafe contract id")
  if (!exists(request$contract_id, envir = catalogues, inherits = FALSE)) {
    directory <- file.path(catalogue, request$contract_id)
    contract <- jsonlite::fromJSON(file.path(directory, "contract.json"), simplifyVector = FALSE)
    manifest <- jsonlite::fromJSON(file.path(directory, "artifact-manifest.json"), simplifyVector = FALSE)
    # Reject malformed and ambiguous declarations, including unselected ones,
    # before projecting anything. Reuse only these in-process checked objects.
    validate(contract, manifest, paste0("almartin82/", package))
    catalogues[[request$contract_id]] <- list(contract = contract, manifest = manifest)
  }
  contract <- catalogues[[request$contract_id]]$contract
  manifest <- catalogues[[request$contract_id]]$manifest
  # Each normal select/warm still revalidates its request and the full manifest.
  # Retain provenance parents, dependencies and all alternatives; omit only the
  # already checked unrelated requests and their repeated pairwise overlap scan.
  matches <- Filter(function(r) identical(r[["function"]], request[["function"]]) &&
    setequal(names(r$selectors), names(request$selectors)) && contains(r$selectors, request$selectors),
    contract$runtime_requests)
  # Keep the normal selector error for an unsupported request.
  if (length(matches)) contract$runtime_requests <- matches
  select(contract, manifest, request[["function"]], request$selectors,
         package_repository = paste0("almartin82/", package))
})
# The entire group's offline inputs stay present until the denial boundary.
# No preseed-all then eviction: refuse an oversized group before any transfer.
assets <- unlist(lapply(selections, function(x) x$artifacts), recursive = FALSE)
identities <- vapply(assets, function(x) x$sha256, "")
sources <- sum(vapply(assets[!duplicated(identities)], function(x) as.double(x$byte_length), 0))
workspace <- max(c(0, vapply(selections, function(x) as.double(x$workspace_bytes), 0)))
if (!is.numeric(group$capacity_bytes) || group$capacity_bytes < sources + workspace)
  stop(sprintf("seed group needs %.0f bytes; configured %.0f", sources + workspace, group$capacity_bytes))
# Git parents remain installed/source-held inputs, never remote descriptors.
# Verify their original recorded bytes before configuring or transferring.
verify_local <- function(asset) {
  relative <- asset$storage$path
  installed <- startsWith(relative, "inst/")
  base <- if (installed) system.file(package = package) else source_root
  if (is.null(base) || !nzchar(base)) stop("explicit owning source root required for ", relative)
  path <- if (installed) file.path(base, sub("^inst/", "", relative)) else file.path(base, relative)
  if (!file.exists(path) || dir.exists(path)) stop("missing local seed input: ", relative)
  path <- normalizePath(path, mustWork = TRUE)
  base <- normalizePath(base, mustWork = TRUE)
  if (!startsWith(path, paste0(base, "/"))) stop("local seed input escapes owning root: ", relative)
  if (file.info(path)$size != asset$byte_length ||
      !identical(digest::digest(file = path, algo = "sha256", serialize = FALSE), asset$sha256))
    stop("local seed input integrity mismatch: ", relative)
  asset$artifact_id
}
remote_selections <- lapply(selections, function(selection) {
  local <- Filter(function(a) a$storage$backend %in% c("git", "git_lfs"), selection$artifacts)
  verified <- vapply(local, verify_local, "")
  remote <- Filter(function(a) a$storage$backend %in% c("github_pages", "release_asset"), selection$artifacts)
  remote_ids <- vapply(remote, `[[`, "", "artifact_id")
  original_ids <- vapply(selection$artifacts, `[[`, "", "artifact_id")
  if (!setequal(c(verified, remote_ids), original_ids)) stop("incomplete seed closure")
  if (!length(remote_ids)) return(NULL)
  # Re-select a remote-only preparation request against the COMPLETE checked
  # manifest. Original parents, dependencies and delivery bindings stay intact.
  contract <- selection$contract
  request <- Filter(function(r) identical(r[["function"]], selection$function_name) &&
    setequal(names(r$selectors), names(selection$selectors)) && contains(r$selectors, selection$selectors),
    contract$runtime_requests)[[1L]]
  request$alternatives <- list(as.list(remote_ids))
  contract$runtime_requests <- list(request)
  projected <- select(contract, selection$manifest, selection$function_name,
                      selection$selectors, selection$package_repository)
  if (!setequal(vapply(projected$artifacts, `[[`, "", "artifact_id"), remote_ids))
    stop("remote seed dependencies require a local input; no resolver projection is permitted")
  projected
})
configure(root = root, capacity_bytes = group$capacity_bytes)
for (selection in remote_selections) if (!is.null(selection)) warm(selection, root = root, offline = FALSE)
message(sprintf("Verified bounded group %s: %.0f source bytes, %.0f peak workspace bytes",
                group$name, sources, workspace))

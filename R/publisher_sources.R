# ==============================================================================
# Historical files read from their public address and checked by SHA-256
# ==============================================================================
#
# inst/extdata/publisher-sources.csv names point-in-time NJDOE files that the
# package does not redistribute. Each row records the public address (nj.gov, or
# an Internet Archive capture where NJDOE has taken the file down), the byte
# length and the SHA-256 of the file as read. capture_url is filled when the
# address in url no longer answers and the file is read from a capture. A download that does not match is
# refused, so a reissued file can never be served as the recorded edition.
# Verified files are reused for the rest of the R session.

.publisher_cache <- new.env(parent = emptyenv())

.publisher_sources <- function() {
  if (is.null(.publisher_cache$sources)) {
    .publisher_cache$sources <- utils::read.csv(
      system.file("extdata", "publisher-sources.csv", package = "njschooldata"),
      colClasses = "character"
    )
  }
  .publisher_cache$sources
}

.publisher_source_url <- function(artifact_id) {
  sources <- .publisher_sources()
  url <- sources$url[sources$artifact_id %in% artifact_id]
  if (length(url) != 1L) {
    stop("No recorded source named ", artifact_id, call. = FALSE)
  }
  url
}

# NULL when the address is not one of the recorded files.
.publisher_source <- function(url, source_type, timeout = 300, retries = 2L) {
  sources <- .publisher_sources()
  row <- sources[sources$url == url, , drop = FALSE]
  if (!nrow(row)) return(NULL)

  store <- file.path(tempdir(), "njschooldata-publisher-sources")
  held <- file.path(store, paste0(row$sha256, ".", source_type))
  if (!file.exists(held)) {
    # A distinct request function keeps this call on the network path.
    request <- function(url, dest, timeout) .default_source_request(url, dest, timeout)
    address <- if (nzchar(row$capture_url)) row$capture_url else url
    result <- download_source(address, source_type, timeout = timeout,
                              retries = retries, request_fn = request)
    if (!identical(result$source_status, "actual")) return(result)
    on.exit(.release_source_result(result), add = TRUE)
    if (!identical(result$digest, row$sha256) ||
        file.info(result$data)$size != as.numeric(row$byte_length)) {
      stop("The file at ", url, " no longer matches the recorded edition ",
           "(SHA-256 ", row$sha256, "). It may have been reissued.", call. = FALSE)
    }
    dir.create(store, showWarnings = FALSE)
    if (!file.copy(result$data, held)) stop("Cannot keep ", url, call. = FALSE)
  }
  copy <- tempfile("njschooldata-publisher-", fileext = paste0(".", source_type))
  if (!file.copy(held, copy)) stop("Cannot read ", url, call. = FALSE)
  out <- new_source_result(
    data = copy, source_status = "actual", source_url = url,
    retrieved_at = file.info(held)$mtime, digest = row$sha256
  )
  out$ownership <- "temporary"
  out$release <- function() unlink(copy)
  out
}

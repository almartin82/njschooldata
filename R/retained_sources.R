# Original files formerly installed in program-sources/. No DOE fallback.
.nj_retained_documents <- function() {
  root <- system.file("extdata", "source-contract", "contracts",
                      "new_jersey_retained_sources", package = "njschooldata")
  if (!nzchar(root)) .historical_error("metadata", "Missing retained source registration")
  read <- function(name) tryCatch(jsonlite::read_json(file.path(root, name)),
    error = function(e) .historical_error("metadata",
      paste("Missing or invalid retained source registration:", conditionMessage(e))))
  list(contract = read("contract.json"), manifest = read("artifact-manifest.json"))
}

.nj_with_retained <- function(id, parse, .transport = NULL) {
  .nj_release_call(function() {
    docs <- .nj_retained_documents()
    selection <- historical_select(docs$contract, docs$manifest,
      "nj_retained_source", list(file_id = id), .nj_release_repository)
    historical_with_assets(selection, function(paths, workspace) {
      parse(paths[[id]])
    }, root = .nj_release_root(), offline = .nj_release_offline(),
    .transport = .transport)
  })
}

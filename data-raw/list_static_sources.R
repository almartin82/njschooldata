# Enumerate the exact URLs used by the ACCESS, NJGPA and ESSA fetchers.
# Rscript data-raw/list_static_sources.R /scratch/njschooldata-static-urls.csv
library(njschooldata)
ns <- asNamespace("njschooldata")
rows <- list()
for (family in c("access", "njgpa", "essa_chronic_absence")) {
  for (year in ns$get_source_years(family)) {
    for (subject in if (family == "njgpa") c("ela", "math") else "") {
      rows[[length(rows) + 1L]] <- data.frame(
        family = family, end_year = year, subject = subject,
        url = ns$resolve_source_url(family, year, subject = subject)
      )
    }
  }
}
write.csv(do.call(rbind, rows), commandArgs(trailingOnly = TRUE)[1], row.names = FALSE)

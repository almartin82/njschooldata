# Exact request grid for the held IDEA-618 archives and PARCC/NJSLA workbooks.
# Rscript data-raw/list_assessment_sped_sources.R /scratch/njschooldata-wp23-urls.csv
library(njschooldata)
ns <- asNamespace("njschooldata")
grid <- ns$.parcc_request_grid()
grid$family <- "assessment"
grid$url <- vapply(seq_len(nrow(grid)), function(i) {
  grade <- grid$grade[i]
  if (grepl("^[0-9]+$", grade)) grade <- as.integer(grade)
  ns$resolve_source_url("parcc", grid$end_year[i], grade = grade, subject = grid$subject[i])
}, "")
sped <- data.frame(end_year = 2015:2018, grade = "", subject = "", family = "sped",
                    url = vapply(2015:2018, ns$build_sped_url, ""))
jobs <- rbind(sped, grid)
jobs$id <- paste0("njschooldata-", jobs$family, "-", jobs$end_year,
  ifelse(nzchar(jobs$subject), paste0("-", jobs$subject, "-", jobs$grade), ""))
jobs$file <- paste0(jobs$id, ifelse(jobs$family == "sped", ".zip", ".xlsx"))
write.csv(jobs, commandArgs(trailingOnly = TRUE)[1L], row.names = FALSE)

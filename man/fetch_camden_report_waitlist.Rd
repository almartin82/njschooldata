\name{fetch_camden_prep_waitlist}
\alias{fetch_camden_prep_waitlist}
\alias{fetch_kipp_cooper_norcross_waitlist}
\title{Camden charter and Renaissance annual report waiting lists}
\usage{
fetch_camden_prep_waitlist()

fetch_kipp_cooper_norcross_waitlist()
}
\value{
A data frame with the reported total and two residence rows. The printed
value is retained in \code{source_value}. \code{n_waitlisted} is missing
for \code{N/A}.
}
\description{
Reads Table 1 of the NJDOE-hosted 2024 Camden Prep and 2022 KIPP Cooper
Norcross reports. Each reports a current list for the named school year.
The report dates do not establish the list observation dates. Camden Prep
cites the charter rule and KIPP cites the Renaissance rule. No grade counts
are inferred.
}

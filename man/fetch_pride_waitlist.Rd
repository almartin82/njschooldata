\name{fetch_pride_waitlist}
\alias{fetch_pride_waitlist}
\title{Pride Academy Charter School waiting list for 2025–26}
\usage{
fetch_pride_waitlist()
}
\value{
A data frame with school name, school year, observation period, grain,
grade, residency, waiting-list count, source URL and PDF page. Missing
grade or residency denotes a dimension absent from that row.
}
\description{
Reads the school description in Pride Academy's NJDOE-hosted FY2025
financial report. The report says Summer 2025 without an exact date.
Grade and residency counts are separate breakdowns whose sums differ.
}

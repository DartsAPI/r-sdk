\name{darts_competitions_calendar}
\alias{darts_competitions_calendar}
\title{Editions across a date range}
\description{
Editions across a date range. \code{status} is \code{completed}, \code{scheduled} or \code{no_results_held}.
}
\usage{
darts_competitions_calendar(from = NULL, to = NULL, status = NULL, organiser = NULL,
  limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{status}{keep to those with this status.}
  \item{organiser}{whose events, such as \code{pdc} or \code{wdf}.}
  \item{limit}{rows a page, up to 200.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/calendar}. Documentation: \url{https://dartsapi.com/documentation}
}

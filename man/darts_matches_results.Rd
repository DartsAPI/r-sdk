\name{darts_matches_results}
\alias{darts_matches_results}
\title{Finished matches by date}
\description{
Finished matches by date. A free key reads yesterday's, and a paid plan reads further.
}
\usage{
darts_matches_results(from = NULL, to = NULL, competition_id = NULL, organiser = NULL,
  player_id = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
  \item{organiser}{whose events, such as \code{pdc} or \code{wdf}.}
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{limit}{rows a page, up to 200.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/results}. Documentation: \url{https://dartsapi.com/documentation}
}

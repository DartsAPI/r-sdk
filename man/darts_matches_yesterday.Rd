\name{darts_matches_yesterday}
\alias{darts_matches_yesterday}
\title{Every match finished yesterday in UTC}
\description{
Every match finished yesterday in UTC.
}
\usage{
darts_matches_yesterday(competition_id = NULL, organiser = NULL, player_id = NULL,
  limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
  \item{organiser}{whose events, such as \code{pdc} or \code{wdf}.}
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{limit}{rows a page, up to 200.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/results/yesterday}. Documentation: \url{https://dartsapi.com/documentation}
}

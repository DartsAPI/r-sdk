\name{darts_matches_get}
\alias{darts_matches_get}
\title{One match in full}
\description{
One match in full.
}
\usage{
darts_matches_get(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_1MR7V3D39Q5CF7P0T4RV}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{match_id\}}. Documentation: \url{https://dartsapi.com/documentation}
}

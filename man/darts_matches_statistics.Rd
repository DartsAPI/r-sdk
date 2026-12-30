\name{darts_matches_statistics}
\alias{darts_matches_statistics}
\title{Each player's averages, 180s, checkouts and legs}
\description{
Each player's averages, 180s, checkouts and legs.
}
\usage{
darts_matches_statistics(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_1MR7V3D39Q5CF7P0T4RV}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{match_id\}/statistics}. Documentation: \url{https://dartsapi.com/documentation}
}

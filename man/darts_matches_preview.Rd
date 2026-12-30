\name{darts_matches_preview}
\alias{darts_matches_preview}
\title{Form, averages and head to head as they stood before the match}
\description{
Form, averages and head to head as they stood before the match.
}
\usage{
darts_matches_preview(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_1MR7V3D39Q5CF7P0T4RV}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{match_id\}/preview}. Documentation: \url{https://dartsapi.com/documentation}
}

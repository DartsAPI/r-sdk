\name{darts_probability_match}
\alias{darts_probability_match}
\title{The same for a real match, as things stood before it}
\description{
The same for a real match, as things stood before it.
}
\usage{
darts_probability_match(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_1MR7V3D39Q5CF7P0T4RV}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{match_id\}/probability}. Documentation: \url{https://dartsapi.com/documentation}
}

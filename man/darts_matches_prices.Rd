\name{darts_matches_prices}
\alias{darts_matches_prices}
\title{Every price reading held for a match, from 2016}
\description{
Every price reading held for a match, from 2016.
}
\usage{
darts_matches_prices(match_id, market = NULL)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_1MR7V3D39Q5CF7P0T4RV}.}
  \item{market}{keep to one market.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/matches/\{match_id\}/prices}. Documentation: \url{https://dartsapi.com/documentation}
}

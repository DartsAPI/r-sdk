\name{darts_rankings_season}
\alias{darts_rankings_season}
\title{Every Tour Card holder at the start of a season}
\description{
Every Tour Card holder at the start of a season.
}
\usage{
darts_rankings_season(season)
}
\arguments{
  \item{season}{a year, such as 2026.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/order-of-merit/seasons/\{season\}}. Documentation: \url{https://dartsapi.com/documentation}
}

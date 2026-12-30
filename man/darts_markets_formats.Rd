\name{darts_markets_formats}
\alias{darts_markets_formats}
\title{How the length of a match changes how often the favourite wins}
\description{
How the length of a match changes how often the favourite wins.
}
\usage{
darts_markets_formats(from = NULL, to = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/markets/formats}. Documentation: \url{https://dartsapi.com/documentation}
}

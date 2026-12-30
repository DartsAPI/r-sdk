\name{darts_markets_calibration}
\alias{darts_markets_calibration}
\title{Implied probability against what happened, in bands of 5 or 10 points}
\description{
Implied probability against what happened, in bands of 5 or 10 points.
}
\usage{
darts_markets_calibration(from = NULL, to = NULL, bucket = NULL, tier = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{bucket}{the width of the bands, 5 or 10 points.}
  \item{tier}{the kind of event, such as \code{players_championship}, \code{european_tour} or \code{world_series}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/markets/calibration}. Documentation: \url{https://dartsapi.com/documentation}
}

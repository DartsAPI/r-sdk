\name{darts_markets_favourites}
\alias{darts_markets_favourites}
\title{How often favourites won, by price and match length}
\description{
How often favourites won, by price and match length.
}
\usage{
darts_markets_favourites(from = NULL, to = NULL, tier = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{tier}{the kind of event, such as \code{players_championship}, \code{european_tour} or \code{world_series}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/markets/favourites}. Documentation: \url{https://dartsapi.com/documentation}
}

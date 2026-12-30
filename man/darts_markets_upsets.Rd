\name{darts_markets_upsets}
\alias{darts_markets_upsets}
\title{The longest-priced winners, and how often outsiders won}
\description{
The longest-priced winners, and how often outsiders won.
}
\usage{
darts_markets_upsets(from = NULL, to = NULL, min_price = NULL, limit = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{min_price}{keep to winners at this price or longer.}
  \item{limit}{rows a page, up to 200.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/markets/upsets}. Documentation: \url{https://dartsapi.com/documentation}
}

\name{darts_markets_disagreements}
\alias{darts_markets_disagreements}
\title{Past matches where the model and the market disagreed, and which was right}
\description{
Past matches where the model and the market disagreed, and which was right.
}
\usage{
darts_markets_disagreements(from = NULL, to = NULL, edge = NULL, limit = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{edge}{how far apart the model and the market were, at least.}
  \item{limit}{rows a page, up to 200.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/markets/value}. Documentation: \url{https://dartsapi.com/documentation}
}

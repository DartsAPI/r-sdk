\name{darts_rankings_lists}
\alias{darts_rankings_lists}
\title{Every other ranking table held, with its seasons}
\description{
Every other ranking table held, with its seasons.
}
\usage{
darts_rankings_lists()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/order-of-merit/lists}. Documentation: \url{https://dartsapi.com/documentation}
}

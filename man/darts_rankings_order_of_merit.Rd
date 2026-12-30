\name{darts_rankings_order_of_merit}
\alias{darts_rankings_order_of_merit}
\title{The table on a day, or the newest held}
\description{
The table on a day, or the newest held.
}
\usage{
darts_rankings_order_of_merit(date = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/order-of-merit}. Documentation: \url{https://dartsapi.com/documentation}
}

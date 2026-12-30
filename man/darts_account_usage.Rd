\name{darts_account_usage}
\alias{darts_account_usage}
\title{The plan, what it reaches, its limits and what is left of them}
\description{
The plan, what it reaches, its limits and what is left of them.
}
\usage{
darts_account_usage()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/usage}. Documentation: \url{https://dartsapi.com/documentation}
}

\name{darts_competitions_organisers}
\alias{darts_competitions_organisers}
\title{Tour bodies and what each runs}
\description{
Tour bodies and what each runs.
}
\usage{
darts_competitions_organisers()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/organisers}. Documentation: \url{https://dartsapi.com/documentation}
}

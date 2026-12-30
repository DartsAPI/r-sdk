\name{darts_history_majors}
\alias{darts_history_majors}
\title{Older televised majors, with their dates}
\description{
Older televised majors, with their dates.
}
\usage{
darts_history_majors(major = NULL)
}
\arguments{
  \item{major}{a main tournament by its key, such as \code{world-championship} or \code{premier-league}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/history/majors}. Documentation: \url{https://dartsapi.com/documentation}
}

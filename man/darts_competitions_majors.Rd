\name{darts_competitions_majors}
\alias{darts_competitions_majors}
\title{Every edition of the main tournaments since 1994, with venue and prize pool}
\description{
Every edition of the main tournaments since 1994, with venue and prize pool. \code{major} is a key such as \code{world-championship} or \code{premier-league}.
}
\usage{
darts_competitions_majors(major = NULL)
}
\arguments{
  \item{major}{a main tournament by its key, such as \code{world-championship} or \code{premier-league}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/major-editions}. Documentation: \url{https://dartsapi.com/documentation}
}

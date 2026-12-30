\name{darts_history_world_championship}
\alias{darts_history_world_championship}
\title{One of them in full, round by round}
\description{
One of them in full, round by round.
}
\usage{
darts_history_world_championship(year, draw = NULL)
}
\arguments{
  \item{year}{a year, such as 2026.}
  \item{draw}{\code{men} or \code{women}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/history/world-championships/\{year\}}. Documentation: \url{https://dartsapi.com/documentation}
}

\name{darts_history_majors_in}
\alias{darts_history_majors_in}
\title{A year's older majors in full, with averages where published}
\description{
A year's older majors in full, with averages where published.
}
\usage{
darts_history_majors_in(year, major = NULL)
}
\arguments{
  \item{year}{a year, such as 2026.}
  \item{major}{a main tournament by its key, such as \code{world-championship} or \code{premier-league}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/history/majors/\{year\}}. Documentation: \url{https://dartsapi.com/documentation}
}

\name{darts_competitions_coverage}
\alias{darts_competitions_coverage}
\title{What is held, measured season by season}
\description{
What is held, measured season by season.
}
\usage{
darts_competitions_coverage(season = NULL, competition_id = NULL)
}
\arguments{
  \item{season}{a year, such as 2026.}
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/coverage}. Documentation: \url{https://dartsapi.com/documentation}
}

\name{darts_ratings_snapshot}
\alias{darts_ratings_snapshot}
\title{The table as it stood on a date, from matches before it only}
\description{
The table as it stood on a date, from matches before it only.
}
\usage{
darts_ratings_snapshot(on = NULL, limit = NULL)
}
\arguments{
  \item{on}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{limit}{rows a page, up to 200.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/ratings/snapshot}. Documentation: \url{https://dartsapi.com/documentation}
}

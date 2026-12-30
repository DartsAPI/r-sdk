\name{darts_ratings_table}
\alias{darts_ratings_table}
\title{The current table, and how well it has forecast}
\description{
The current table, and how well it has forecast.
}
\usage{
darts_ratings_table(limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{limit}{rows a page, up to 200.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/ratings}. Documentation: \url{https://dartsapi.com/documentation}
}

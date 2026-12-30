\name{darts_ratings_movers}
\alias{darts_ratings_movers}
\title{The biggest risers and fallers over 7 to 365 days (30 when left out)}
\description{
The biggest risers and fallers over 7 to 365 days (30 when left out).
}
\usage{
darts_ratings_movers(days = NULL, limit = NULL)
}
\arguments{
  \item{days}{over how many days, 7 to 365. 30 when left out.}
  \item{limit}{rows a page, up to 200.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/ratings/movers}. Documentation: \url{https://dartsapi.com/documentation}
}

\name{darts_rankings_list}
\alias{darts_rankings_list}
\title{One ranking table, such as \code{challenge_tour}}
\description{
One ranking table, such as \code{challenge_tour}.
}
\usage{
darts_rankings_list(list_id, season = NULL)
}
\arguments{
  \item{list_id}{which table, such as \code{challenge_tour}. \code{darts_rankings_lists()} has them all.}
  \item{season}{a year, such as 2026.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/order-of-merit/lists/\{list\}}. Documentation: \url{https://dartsapi.com/documentation}
}

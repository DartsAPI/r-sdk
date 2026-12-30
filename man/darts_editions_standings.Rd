\name{darts_editions_standings}
\alias{darts_editions_standings}
\title{League and group tables, Premier League nights included}
\description{
League and group tables, Premier League nights included.
}
\usage{
darts_editions_standings(edition_id)
}
\arguments{
  \item{edition_id}{an edition id, such as \code{ev_EWBK3V}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/editions/\{edition_id\}/standings}. Documentation: \url{https://dartsapi.com/documentation}
}

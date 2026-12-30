\name{darts_competitions_get}
\alias{darts_competitions_get}
\title{One competition and its editions}
\description{
One competition and its editions.
}
\usage{
darts_competitions_get(competition_id)
}
\arguments{
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/competitions/\{competition_id\}}. Documentation: \url{https://dartsapi.com/documentation}
}

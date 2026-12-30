\name{darts_matches_live}
\alias{darts_matches_live}
\title{Matches in play, with scores, averages and how fresh they are}
\description{
Matches in play, with scores, averages and how fresh they are.
}
\usage{
darts_matches_live(competition_id = NULL)
}
\arguments{
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/live}. Documentation: \url{https://dartsapi.com/documentation}
}

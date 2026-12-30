\name{darts_players_get}
\alias{darts_players_get}
\title{A player's profile and record}
\description{
A player's profile and record.
}
\usage{
darts_players_get(player_id)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/players/\{player_id\}}. Documentation: \url{https://dartsapi.com/documentation}
}

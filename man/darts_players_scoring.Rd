\name{darts_players_scoring}
\alias{darts_players_scoring}
\title{Averages, 180s, checkouts and legs on and against the throw}
\description{
Averages, 180s, checkouts and legs on and against the throw.
}
\usage{
darts_players_scoring(player_id, from = NULL, to = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/players/\{player_id\}/scoring}. Documentation: \url{https://dartsapi.com/documentation}
}

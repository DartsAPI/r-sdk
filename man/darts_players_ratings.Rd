\name{darts_players_ratings}
\alias{darts_players_ratings}
\title{A player's rating, match by match}
\description{
A player's rating, match by match.
}
\usage{
darts_players_ratings(player_id, from = NULL, to = NULL)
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

Endpoint: \code{GET /v1/players/\{player_id\}/ratings}. Documentation: \url{https://dartsapi.com/documentation}
}

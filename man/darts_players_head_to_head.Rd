\name{darts_players_head_to_head}
\alias{darts_players_head_to_head}
\title{Two players' record and meetings}
\description{
Two players' record and meetings. Use \code{max} for more meetings.
}
\usage{
darts_players_head_to_head(player_id, opponent_id, from = NULL, to = NULL, limit = NULL,
  cursor = NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{opponent_id}{the other player's id.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{limit}{rows a page, up to 200.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/head-to-head}. Documentation: \url{https://dartsapi.com/documentation}
}

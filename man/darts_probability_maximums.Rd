\name{darts_probability_maximums}
\alias{darts_probability_maximums}
\title{How many 180s a pairing is expected to bring}
\description{
How many 180s a pairing is expected to bring.
}
\usage{
darts_probability_maximums(player_id, opponent_id, line = NULL, legs = NULL,
  sets = NULL, format = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{opponent_id}{the other player's id.}
  \item{line}{a number of 180s, such as 6.5.}
  \item{legs}{the legs that win the match, or each set.}
  \item{sets}{the sets that win the match.}
  \item{format}{\code{legs} or \code{sets}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/props/180s}. Documentation: \url{https://dartsapi.com/documentation}
}

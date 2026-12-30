\name{darts_probability_pairing}
\alias{darts_probability_pairing}
\title{Any two players over any length}
\description{
Any two players over any length: \code{legs = 6}, or \code{format = "sets", sets = 4, legs = 3}.
}
\usage{
darts_probability_pairing(player_id, opponent_id, legs = NULL, sets = NULL,
  format = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{opponent_id}{the other player's id.}
  \item{legs}{the legs that win the match, or each set.}
  \item{sets}{the sets that win the match.}
  \item{format}{\code{legs} or \code{sets}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/probability}. Documentation: \url{https://dartsapi.com/documentation}
}

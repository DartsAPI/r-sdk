\name{darts_probability_finishing}
\alias{darts_probability_finishing}
\title{The chance of a big checkout or a nine-darter}
\description{
The chance of a big checkout or a nine-darter.
}
\usage{
darts_probability_finishing(player_id, opponent_id, legs = NULL, sets = NULL,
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

Endpoint: \code{GET /v1/props/finishing}. Documentation: \url{https://dartsapi.com/documentation}
}

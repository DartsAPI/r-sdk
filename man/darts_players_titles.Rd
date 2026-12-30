\name{darts_players_titles}
\alias{darts_players_titles}
\title{Every tournament a player has won and every final lost}
\description{
Every tournament a player has won and every final lost, newest first, with totals by kind of event and by year. \code{result} is \code{won} or \code{runner_up}.
}
\usage{
darts_players_titles(player_id, from = NULL, to = NULL, tier = NULL, result = NULL,
  limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{tier}{the kind of event, such as \code{players_championship}, \code{european_tour} or \code{world_series}.}
  \item{result}{\code{won} or \code{runner_up}.}
  \item{limit}{rows a page, up to 200.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/players/\{player_id\}/titles}. Documentation: \url{https://dartsapi.com/documentation}
}

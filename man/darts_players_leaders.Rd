\name{darts_players_leaders}
\alias{darts_players_leaders}
\title{A leaderboard}
\description{
A leaderboard. \code{metric} is \code{wins}, \code{matches} or a statistic such as \code{three_dart_avg}, \code{count_180} or \code{checkout_pct}.
}
\usage{
darts_players_leaders(metric = NULL, season = NULL, tier = NULL, edition_id = NULL,
  round = NULL, min_matches = NULL, limit = NULL)
}
\arguments{
  \item{metric}{the figure, such as \code{three_dart_avg}, \code{count_180} or \code{checkout_pct}.}
  \item{season}{a year, such as 2026.}
  \item{tier}{the kind of event, such as \code{players_championship}, \code{european_tour} or \code{world_series}.}
  \item{edition_id}{an edition id, such as \code{ev_EWBK3V}.}
  \item{round}{a round, such as \code{final} or \code{last_16}.}
  \item{min_matches}{matches a player needs to be listed.}
  \item{limit}{rows a page, up to 200.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/leaders}. Documentation: \url{https://dartsapi.com/documentation}
}

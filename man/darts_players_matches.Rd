\name{darts_players_matches}
\alias{darts_players_matches}
\title{Every finished match, newest first}
\description{
Every finished match, newest first. \code{include = "statistics"} puts both players' figures on every match.
}
\usage{
darts_players_matches(player_id, from = NULL, to = NULL, competition_id = NULL,
  organiser = NULL, opponent_id = NULL, edition_id = NULL, tier = NULL, include = NULL,
  limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
  \item{organiser}{whose events, such as \code{pdc} or \code{wdf}.}
  \item{opponent_id}{the other player's id.}
  \item{edition_id}{an edition id, such as \code{ev_EWBK3V}.}
  \item{tier}{the kind of event, such as \code{players_championship}, \code{european_tour} or \code{world_series}.}
  \item{include}{\code{statistics} for both players' figures on every match.}
  \item{limit}{rows a page, up to 200.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/players/\{player_id\}/matches}. Documentation: \url{https://dartsapi.com/documentation}
}

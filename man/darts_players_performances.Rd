\name{darts_players_performances}
\alias{darts_players_performances}
\title{The best single match performances, highest first}
\description{
The best single match performances, highest first. \code{metric} is \code{three_dart_avg} when left out, and also \code{count_180}, \code{highest_checkout}, \code{checkout_pct} and others.
}
\usage{
darts_players_performances(metric = NULL, min_value = NULL, player_id = NULL,
  competition_id = NULL, edition_id = NULL, tier = NULL, round = NULL, from = NULL,
  to = NULL, min_legs = NULL, limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{metric}{the figure, such as \code{three_dart_avg}, \code{count_180} or \code{checkout_pct}.}
  \item{min_value}{keep to performances of this much or more.}
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
  \item{edition_id}{an edition id, such as \code{ev_EWBK3V}.}
  \item{tier}{the kind of event, such as \code{players_championship}, \code{european_tour} or \code{world_series}.}
  \item{round}{a round, such as \code{final} or \code{last_16}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{min_legs}{keep to matches of this many legs or more.}
  \item{limit}{rows a page, up to 200.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/performances}. Documentation: \url{https://dartsapi.com/documentation}
}

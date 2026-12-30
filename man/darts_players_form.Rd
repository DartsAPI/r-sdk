\name{darts_players_form}
\alias{darts_players_form}
\title{Recent form over 5 to 100 matches (20 when left out)}
\description{
Recent form over 5 to 100 matches (20 when left out), or as it stood on a day with \code{as_of}.
}
\usage{
darts_players_form(player_id, matches = NULL, tier = NULL, competition_id = NULL,
  as_of = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_VEB8HM}.}
  \item{matches}{how many matches, 5 to 100. 20 when left out.}
  \item{tier}{the kind of event, such as \code{players_championship}, \code{european_tour} or \code{world_series}.}
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
  \item{as_of}{the form as it stood on this day, as \code{YYYY-MM-DD} or a \code{Date}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/players/\{player_id\}/form}. Documentation: \url{https://dartsapi.com/documentation}
}

\name{darts_players_search}
\alias{darts_players_search}
\title{Search and list}
\description{
Search and list. Accents are folded, and home nations are \code{gb-eng}, \code{gb-sct}, \code{gb-wls} and \code{gb-nir}.
}
\usage{
darts_players_search(q = NULL, country_code = NULL, active = NULL, limit = NULL,
  page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{q}{part of a name.}
  \item{country_code}{a country, such as \code{nl} or \code{gb-eng}.}
  \item{active}{\code{TRUE} for players still active only.}
  \item{limit}{rows a page, up to 200.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/players}. Documentation: \url{https://dartsapi.com/documentation}
}

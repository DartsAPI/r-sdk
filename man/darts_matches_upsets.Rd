\name{darts_matches_upsets}
\alias{darts_matches_upsets}
\title{The biggest upsets of a day, or of a range of up to 31 days, and why each was one}
\description{
The biggest upsets of a day, or of a range of up to 31 days, and why each was one.
}
\usage{
darts_matches_upsets(date = NULL, from = NULL, to = NULL, competition_id = NULL,
  max_chance = NULL, limit = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{competition_id}{a competition id, such as \code{cp_8MAGNP}.}
  \item{max_chance}{keep to winners who had this chance or less beforehand, in percent.}
  \item{limit}{rows a page, up to 200.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/upsets}. Documentation: \url{https://dartsapi.com/documentation}
}

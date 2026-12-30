\name{darts_matches_changes}
\alias{darts_matches_changes}
\title{Everything added or changed since a cursor, oldest first; the last day without one}
\description{
Everything added or changed since a cursor, oldest first; the last day without one. \code{kind} is \code{match}, \code{player}, \code{event} or \code{correction}. Keep the last page's \code{next_cursor} and pass it as \code{since} next time.
}
\usage{
darts_matches_changes(since = NULL, kind = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{since}{the cursor of the last answer. The last day when left out.}
  \item{kind}{\code{match}, \code{player}, \code{event} or \code{correction}.}
  \item{limit}{rows a page, up to 200.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://dartsapi.com/pricing}

Endpoint: \code{GET /v1/changes}. Documentation: \url{https://dartsapi.com/documentation}
}

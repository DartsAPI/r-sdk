\name{darts_history_world_championships}
\alias{darts_history_world_championships}
\title{The BDO's from 1978 to 2020 and the WDF's of 2023 and 2024}
\description{
The BDO's from 1978 to 2020 and the WDF's of 2023 and 2024. \code{draw} is \code{men} (when left out) or \code{women}.
}
\usage{
darts_history_world_championships(draw = NULL)
}
\arguments{
  \item{draw}{\code{men} or \code{women}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/history/world-championships}. Documentation: \url{https://dartsapi.com/documentation}
}

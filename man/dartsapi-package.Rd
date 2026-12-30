\name{dartsapi-package}
\alias{dartsapi-package}
\alias{dartsapi}
\docType{package}
\title{The Darts API from R}
\description{
One function for each call of the Darts API. Lists come back as data frames, ready to study.
}
\details{
Get a free key at \url{https://dartsapi.com/free-api-key}, then use \code{\link{darts_key}} or set \code{DARTS_API_KEY} in your \code{.Renviron} file.
The documentation shows the fields of each answer: \url{https://dartsapi.com/documentation}
}
\examples{
\dontrun{
darts_key("your key")
darts_matches_yesterday(max = Inf)
}
}
\keyword{package}

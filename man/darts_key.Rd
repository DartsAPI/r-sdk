\name{darts_key}
\alias{darts_key}
\title{Give your key for this session}
\description{
Used by every call until R is closed. Without it the key is read from \code{DARTS_API_KEY}, which can be kept in your
\code{.Renviron} file. Get a free key at \url{https://dartsapi.com/free-api-key}
}
\usage{
darts_key(key = NULL)
}
\arguments{
  \item{key}{your key. Left out, nothing changes.}
}
\value{
\code{TRUE} when there is a key to use, invisibly. The key itself is never shown.
}

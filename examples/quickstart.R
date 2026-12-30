# Yesterday's darts results, event by event. Works on the free key.
#
# Run: DARTS_API_KEY=... Rscript examples/quickstart.R
library(dartsapi)

results <- darts_matches_yesterday(max = Inf)
if (nrow(results)) {
  for (event in split(results, results$event.name)) {
    cat("\n", event$event.name[1], "\n", sep = "")
    cat(sprintf("  %-26s %s - %s  %s\n", event$winner.name, event$winner.score, event$loser.score, event$loser.name), sep = "")
  }
} else {
  cat("No matches finished yesterday.\n")
}

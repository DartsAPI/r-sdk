# Several players' ratings on one chart, saved as ratings.png. Needs a paid plan.
#
# Run: DARTS_API_KEY=... Rscript examples/rating-chart.R pl_VEB8HM pl_PMAW5J
library(dartsapi)

ids <- commandArgs(trailingOnly = TRUE)
if (!length(ids)) ids <- c("pl_VEB8HM", "pl_PMAW5J")
names <- vapply(ids, function(id) darts_players_get(id)$name, "")
lines <- lapply(ids, function(id) {
  history <- darts_players_ratings(id, from = Sys.Date() - 2 * 365)$history
  data.frame(day = as.Date(history$played_on), rating = history$after)
})

every <- do.call(rbind, lines)
png("ratings.png", width = 1200, height = 700, res = 130)
plot(range(every$day), range(every$rating), type = "n", xlab = "", ylab = "Rating")
for (n in seq_along(lines)) graphics::lines(lines[[n]], col = n + 1, lwd = 2)
legend("bottomright", names, col = seq_along(names) + 1, lwd = 2, bty = "n")
invisible(dev.off())
cat("Saved ratings.png:", paste(names, collapse = ", "), "\n")

# A player's form, and their record and average by year. Needs a paid plan.
#
# Run: DARTS_API_KEY=... Rscript examples/player-report.R pl_VEB8HM
library(dartsapi)

id <- c(commandArgs(trailingOnly = TRUE), "pl_VEB8HM")[1]
cat(darts_players_get(id)$name, "\n")

form <- darts_players_form(id, matches = 20)
cat(sprintf("Last %s: won %s, lost %s, average %s\n\n", form$over, form$won, form$lost, form$three_dart_avg))

years <- darts_players_splits(id, by = "year")$splits$year
print(years[, c("label", "matches", "won", "three_dart_avg")], row.names = FALSE)

# The top of the Order of Merit today. Works on the free key.
#
# Run: DARTS_API_KEY=... Rscript examples/order-of-merit.R
library(dartsapi)

oom <- darts_rankings_order_of_merit()
top <- head(oom$table, 32)
cat("Order of Merit,", oom$date, "\n\n")
print(data.frame(position = top$position, name = top$name, pounds = format(top$prize_money_gbp, big.mark = ",")), row.names = FALSE)

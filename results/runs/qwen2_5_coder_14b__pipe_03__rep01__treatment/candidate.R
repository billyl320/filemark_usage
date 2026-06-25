# Summaries and EDA for mtcars
d <- mtcars
col_mean <- mean(d$mpg, na.rm = TRUE)
print(col_mean)

col_sd <- sd(d$mpg, na.rm = TRUE)
print(col_sd)

png('plot.png')
hist(d$mpg, main='Histogram of MPG', xlab='MPG', ylab='Frequency', col='blue', border='black')
dev.off()

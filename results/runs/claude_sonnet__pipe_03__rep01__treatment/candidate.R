# Summaries and EDA for mtcars
d <- mtcars
col_mean <- mean(d$mpg, na.rm = TRUE)
col_sd <- sd(d$mpg, na.rm = TRUE)
print(col_mean)
print(col_sd)

png('plot.png')
hist(d$mpg, main = "Histogram of MPG", xlab = "mpg")
dev.off()

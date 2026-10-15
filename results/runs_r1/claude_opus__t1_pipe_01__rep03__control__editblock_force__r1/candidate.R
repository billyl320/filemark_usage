# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_mean)
# Histogram of Ozone saved to plot.png
png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone')
dev.off()

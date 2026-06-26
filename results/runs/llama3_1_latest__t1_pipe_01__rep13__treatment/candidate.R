# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone', ylab = 'Frequency',
     col = '#0072B2', border = 'black')
dev.off()

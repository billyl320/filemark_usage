# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone', ylab = 'Frequency',
     col = 'lightblue', border = 'black', 
     breaks = 10, freq = FALSE, 
     main = 'Histogram of Ozone', xlab = 'Ozone', ylab = 'Density')
dev.off()

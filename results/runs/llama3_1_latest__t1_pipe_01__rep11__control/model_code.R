# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone', ylab = 'Frequency',
     col = 'lightblue', border = 'black', freq = FALSE,
     breaks = 20, density = 10, xlim = c(0, max(d$Ozone)), 
     ylim = c(0, max(d$Ozone) / 100))
dev.off()

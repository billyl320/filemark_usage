# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_mean)
print(col_sd)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone Level', ylab = 'Frequency',
     col = 'lightblue', border = 'black', 
     xlim = c(0, 500), ylim = c(0, 50))
dev.off()

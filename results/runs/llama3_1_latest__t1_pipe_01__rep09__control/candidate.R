# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone', ylab = 'Frequency',
     col = 'lightblue', border = 'black', 
     xlim = c(0, max(d$Ozone)), 
     ylim = c(0, 1.1 * max(table(binwidth = 10)(hist(d$Ozone)))),
     breaks = 20)
dev.off()

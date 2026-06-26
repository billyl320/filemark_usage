# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone', ylab = 'Frequency',
     col = 'lightblue', border = 'black', 
     xaxt = 'n', yaxt = 'n')
axis(1, at = seq(0, 200, by = 50), labels = seq(0, 200, by = 50))
axis(2)
box()
dev.off()

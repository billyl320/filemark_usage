# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone', ylab = 'Frequency',
     col = 'lightblue', border = 'black', density = 15,
     freq = FALSE, axes = FALSE)
box()
axis(1, at = seq(0, 200, by = 20), labels = seq(0, 200, by = 20))
axis(2, las = 1)
legend('topright', legend = c(expression(paste('Mean: ', mu)), expression(paste('SD: ', sigma))),
       lty = 1, col = c('black', 'red'), bty = 'n')
dev.off()

# Summaries and EDA for airquality
d <- airquality

# Calculate column mean ignoring missing values
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

# Calculate NA-aware standard deviation of 'Ozone'
col_sd <- sd(d$Ozone, na.rm = TRUE)

# Create a base-R histogram and save it to plot.png
png('plot.png')
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone", ylab = "Frequency")
dev.off()

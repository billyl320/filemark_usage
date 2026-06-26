# Summaries and EDA for airquality
d <- airquality

# Calculate mean of column 'Ozone', ignoring missing values (na.rm)
col_mean <- mean(d$Ozone, na.rm = TRUE)

# Store the NA-aware standard deviation of 'Ozone' in 'col_sd'
col_sd <- sd(d$Ozone, na.rm = TRUE)

# Print the calculated statistics
print(col_mean)
print(col_sd)

# Create a base-R histogram of d$Ozone and save it to plot.png
png('plot.png')
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone", ylab = "Frequency")
dev.off()

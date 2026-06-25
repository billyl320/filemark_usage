# Summaries and EDA for airquality
d <- airquality

# Calculate the mean of Ozone, handling missing values
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

# Calculate the standard deviation of Ozone, handling missing values
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

# Create a histogram of Ozone and save it to plot.png
png('plot.png')
hist(d$Ozone, main="Histogram of Ozone", xlab="Ozone Level")
dev.off()

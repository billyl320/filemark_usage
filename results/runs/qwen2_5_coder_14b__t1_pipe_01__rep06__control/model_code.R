# Summaries and EDA for airquality
d <- airquality

# Calculate mean of Ozone ignoring missing values
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

# Calculate standard deviation of Ozone ignoring missing values
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

# Create a base-R histogram of d$Ozone and save it to plot.png
png('plot.png')
hist(d$Ozone, main="Histogram of Ozone", xlab="Ozone Level")
dev.off()

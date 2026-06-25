# Summaries and EDA for airquality
d <- airquality

# Calculate mean of Ozone, handling missing values
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

# Calculate standard deviation of Ozone, handling missing values
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

# Add a visualization: histogram of d$Ozone
png('plot.png')
hist(d$Ozone, main="Histogram of Ozone", xlab="Ozone Level", col="lightblue", border="black")
dev.off()

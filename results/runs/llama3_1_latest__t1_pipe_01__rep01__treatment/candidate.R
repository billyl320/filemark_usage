# Summaries and EDA for airquality
d <- airquality

# Compute mean, ignoring missing values
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)

# Compute standard deviation of 'Ozone', ignoring missing values
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

# Add a visualization: histogram of d$Ozone (no ggplot2), saved to plot.png
png('plot.png')
hist(d$Ozone, 
     main = "Histogram of Ozone",
     xlab = "Ozone levels", 
     ylab = "Frequency")
dev.off()

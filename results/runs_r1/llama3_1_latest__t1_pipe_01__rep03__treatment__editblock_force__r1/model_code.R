# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(paste("Mean of Ozone:", col_mean))
print(paste("Standard Deviation of Ozone:", col_sd))

# TODO: add a visualization
png('plot.png')
hist(d$Ozone, main="Histogram of Ozone", xlab="Ozone", ylab="Frequency",
     col="lightblue", border="black")
dev.off()

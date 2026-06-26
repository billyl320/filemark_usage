# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd  <- sd(d$Ozone, na.rm = TRUE)
print(paste("Mean:", col_mean))
print(paste("Standard Deviation:", col_sd))

png('plot.png')
hist(d$Ozone, main="Histogram of Ozone", xlab="Ozone Levels",
     ylab="Frequency", border="black", 
     col="lightblue", density=TRUE)
dev.off()

# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(paste("Mean Ozone: ", col_mean))
print(paste("Standard Deviation Ozone: ", col_sd))

png('plot.png')
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone", ylab = "Frequency", 
     border = "black", col = "lightblue")
dev.off()

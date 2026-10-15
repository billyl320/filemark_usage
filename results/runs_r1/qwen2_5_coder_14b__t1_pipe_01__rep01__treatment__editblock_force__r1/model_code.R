<<<<<<< SEARCH
col_mean <- mean(d$Ozone)
print(col_mean)
=======
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(paste("Mean Ozone:", col_mean))
print(paste("Standard Deviation of Ozone:", col_sd))
>>>>>>> REPLACE

<<<<<<< SEARCH
# TODO: add a visualization
=======
png('plot.png')
hist(d$Ozone, main="Histogram of Ozone", xlab="Ozone Level", ylab="Frequency")
dev.off()
>>>>>>> REPLACE

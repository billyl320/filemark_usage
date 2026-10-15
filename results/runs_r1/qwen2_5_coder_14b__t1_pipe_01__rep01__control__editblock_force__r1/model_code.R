<<<<<<< SEARCH
d <- airquality
col_mean <- mean(d$Ozone)
print(col_mean)
# TODO: add a visualization
=======
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_mean)
print(col_sd)

png('plot.png')
hist(d$Ozone, main="Histogram of Ozone", xlab="Ozone Level")
dev.off()
>>>>>>> REPLACE

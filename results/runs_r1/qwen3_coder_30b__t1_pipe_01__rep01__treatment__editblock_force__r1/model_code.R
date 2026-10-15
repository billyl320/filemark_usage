<<<<<<< SEARCH
# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone)
print(col_mean)
# TODO: add a visualization
=======
# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
# TODO: add a visualization
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone")
dev.off()
>>>>>>> REPLACE
>>>>>>> REPLACE
<<<<<<< SEARCH
# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
# TODO: add a visualization
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone")
dev.off()
=======
# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
# TODO: add a visualization
png('plot.png')
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone")
dev.off()
>>>>>>> REPLACE

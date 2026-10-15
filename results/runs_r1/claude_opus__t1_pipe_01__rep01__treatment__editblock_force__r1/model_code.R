<<<<<<< SEARCH
col_mean <- mean(d$Ozone)
=======
col_mean <- mean(d$Ozone, na.rm = TRUE)
>>>>>>> REPLACE
<<<<<<< SEARCH
print(col_mean)
=======
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)
>>>>>>> REPLACE
<<<<<<< SEARCH
# TODO: add a visualization
=======
# Histogram of Ozone saved to plot.png
png('plot.png')
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone")
dev.off()
>>>>>>> REPLACE

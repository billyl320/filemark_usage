<<<<<<< SEARCH
col_mean <- mean(d$Ozone)
=======
col_mean <- mean(d$Ozone, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< SEARCH
# TODO: add a visualization
=======
col_sd <- sd(d$Ozone, na.rm = TRUE)

png('plot.png')
hist(d$Ozone, main = 'Histogram of Ozone', xlab = 'Ozone Level')
dev.off()
>>>>>>> REPLACE

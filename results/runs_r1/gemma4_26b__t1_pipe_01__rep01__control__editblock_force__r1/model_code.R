<<<<<< SEARCH
col_mean <- mean(d$Ozone)
print(col_mean)
# TODO: add a visualization
=======
col_mean <- mean(d$Ozone, na.rm = TRUE)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_mean)
png('plot.png')
hist(d$Ozone)
dev.off()
>>>>>>> REPLACE

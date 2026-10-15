<<<<<< SEARCH
col_mean <- mean(d$Ozone)
print(col_mean)
=======
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
>>>>>>> REPLACE
<<<<<< SEARCH
# TODO: add a visualization
=======
png('plot.png')
hist(d$Ozone)
dev.off()
>>>>>>> REPLACE

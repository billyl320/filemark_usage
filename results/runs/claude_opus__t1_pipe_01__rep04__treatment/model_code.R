# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)
# Visualization: histogram of Ozone (base R), saved to plot.png
png('plot.png')
hist(d$Ozone,
     main = "Histogram of Ozone",
     xlab = "Ozone",
     col = "lightblue")
dev.off()

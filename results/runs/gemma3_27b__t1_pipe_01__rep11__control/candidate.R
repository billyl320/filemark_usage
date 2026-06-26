# Summaries and EDA for airquality
d <- airquality
col_mean <- mean(d$Ozone, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$Ozone, na.rm = TRUE)
print(col_sd)

# Create a histogram of Ozone
png('plot.png')
hist(d$Ozone, main = "Histogram of Ozone Levels", xlab = "Ozone (ppb)", col = "skyblue")
dev.off()

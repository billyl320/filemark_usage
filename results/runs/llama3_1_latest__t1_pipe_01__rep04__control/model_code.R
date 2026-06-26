# Summaries and EDA for airquality
d <- airquality

# Calculate mean of Ozone column ignoring missing values (na.rm)
col_mean <- mean(d$Ozone, na.rm = TRUE)

# Calculate NA-aware standard deviation of 'Ozone'
col_sd <- sd(d$Ozone, na.rm = TRUE)

print(col_mean)
print(col_sd)

# Create a base-R histogram of d$Ozone and save it to plot.png
png('plot.png')
hist(d$Ozone, main = "Histogram of Ozone", xlab = "Ozone", ylab = "Frequency",
     col = 'lightblue', border = 'black')
dev.off()

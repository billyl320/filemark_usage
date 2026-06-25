# Summaries and EDA for mtcars
d <- mtcars
col_mean <- mean(d$mpg, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$mpg, na.rm = TRUE)
print(col_sd)

# Create histogram and save to plot.png
png('plot.png')
hist(d$mpg, main = "Histogram of MPG", xlab = "Miles per Gallon", col = "lightblue")
dev.off()

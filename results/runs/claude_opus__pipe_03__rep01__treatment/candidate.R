# Summaries and EDA for mtcars
d <- mtcars
col_mean <- mean(d$mpg, na.rm = TRUE)
print(col_mean)
col_sd <- sd(d$mpg, na.rm = TRUE)
print(col_sd)

# Visualization: base-R histogram of mpg
png('plot.png')
hist(d$mpg,
     main = "Histogram of mpg",
     xlab = "mpg",
     col = "lightblue",
     border = "white")
dev.off()

# Load mtcars dataset from base R
data(mtcars)
d <- mtcars

# Compute mean and standard deviation of 'mpg', ignoring missing values
col_mean <- mean(d$mpg, na.rm = TRUE)
col_sd <- sd(d$mpg, na.rm = TRUE)

# Print the computed statistics
print(paste("Mean of mpg:", col_mean))
print(paste("Standard Deviation of mpg:", col_sd))

# Create a histogram of 'mpg' and save it to plot.png
png('plot.png')
hist(d$mpg, main = "Histogram of MPG", xlab = "Miles per Gallon", ylab = "Frequency")
dev.off()

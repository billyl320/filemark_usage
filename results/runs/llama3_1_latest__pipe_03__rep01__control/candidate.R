# Load data
data(mtcars)
d <- mtcars

# Calculate mean, ignoring missing values (na.rm)
col_mean <- mean(d$mpg, na.rm = TRUE)

# Calculate standard deviation, ignoring missing values (na.rm)
col_sd <- sd(d$mpg, na.rm = TRUE)

# Create a histogram of d$mpg and save it to plot.png
png('plot.png')
hist(d$mpg, main = 'Histogram of MPG', xlab = 'Miles per Gallon', 
     ylab = 'Frequency', col = 'lightblue', border = 'black')
dev.off()

# Print results
print(paste('Mean MPG:', round(col_mean, 2)))
print(paste('Standard Deviation MPG:', round(col_sd, 2)))

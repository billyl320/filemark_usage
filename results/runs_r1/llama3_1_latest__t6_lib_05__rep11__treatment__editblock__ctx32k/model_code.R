<<<<<<< analyze_block_2
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)            # [block 2]
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> analyze_block_2

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
>>>>>>> analyze_block_25

<<<<<<< analyze_block_50
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 50]
>>>>>>> analyze_block_50

<<<<<<< analyze_block_73
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 73]
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
>>>>>>> analyze_block_73

<<<<<<< analyze_block_76
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 76]
>>>>>>> analyze_block_76

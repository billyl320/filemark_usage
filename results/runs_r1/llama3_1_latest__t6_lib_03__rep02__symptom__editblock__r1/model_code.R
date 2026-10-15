<<<<<<< analyze_block_2
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_2

<<<<<<< analyze_block_5
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 5]
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_5

<<<<<<< analyze_block_4
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 4]
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_4

<<<<<<< analyze_block_9
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 9]
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_9

<<<<<<< analyze_block_95
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 95]
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_95

<<<<<<< analyze_block_2
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_5
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 5]
=======
average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
>>>>>>> REPLACE

<<<<<<< analyze_block_44
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)            # [block 44]
=======
two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 44]
>>>>>>> REPLACE

<<<<<<< analyze_block_89
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)            # [block 89]
=======
two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 89]
>>>>>>> REPLACE

<<<<<<< analyze_block_95
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 95]
=======
average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
>>>>>>> REPLACE

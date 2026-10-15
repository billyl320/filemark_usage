<<<<<<< analyze_block_11
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_11

<<<<<<< analyze_block_13
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)            # [block 13]
>>>>>>> analyze_block_14
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_22
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 22]
>>>>>>> analyze_block_23
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_34
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 34]
>>>>>>> analyze_block_38
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)

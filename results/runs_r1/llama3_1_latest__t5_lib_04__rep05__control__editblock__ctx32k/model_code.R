<<<<<<< analyze_block_11
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)
>>>>>>> analyze_block_23
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_22
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)
>>>>>>> analyze_block_32
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)

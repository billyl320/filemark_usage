<<<<<<< analyze_block_1
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)            # [block 1]
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_5
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 1)                 # [block 5]
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)
>>>>>>> analyze_block_5

<<<<<<< analyze_block_6
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)            # [block 6]
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_6

<<<<<<< analyze_block_7
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_7

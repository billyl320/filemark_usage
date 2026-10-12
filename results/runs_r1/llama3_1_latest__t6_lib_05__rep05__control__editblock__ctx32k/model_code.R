<<<<<<< analyze_block_2
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)            # [block 2]
>>>>>>> analyze_block_2
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 2]

<<<<<<< analyze_block_5
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_5
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
sdz <- 1
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< analyze_block_15
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 15]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_15
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 15]
sdz <- 1
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< analyze_block_3
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_3
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

<<<<<<< analyze_block_21
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 21]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_21
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 21]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

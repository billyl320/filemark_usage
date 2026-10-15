<<<<<<< analyze_block_1
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)            # [block 1]
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_5
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 5]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_5

<<<<<<< analyze_block_6
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)            # [block 6]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_6

<<<<<<< analyze_block_7
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_7

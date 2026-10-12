<<<<<<< analyze_block_11
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 11]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 11]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_11

<<<<<<< analyze_block_17
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_17

<<<<<<< analyze_block_19
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 19]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 19]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_19

<<<<<<< analyze_block_23
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 23]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 23]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_23

<<<<<<< analyze_block_25
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_29
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 29]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 29]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_29

<<<<<<< analyze_block_33
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 33]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 33]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_33

<<<<<<< analyze_block_35
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 35]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 35]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_35

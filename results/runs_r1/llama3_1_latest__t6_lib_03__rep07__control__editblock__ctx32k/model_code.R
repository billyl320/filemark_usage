<<<<<<< analyze_block_16
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 16]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 16]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_16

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
list(sdz = 1, mnz = mean(z))
>>>>>>> analyze_block_17

<<<<<<< analyze_block_20
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 20]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 20]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_20

<<<<<<< analyze_block_23
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 23]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 23]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_23

<<<<<<< analyze_block_26
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 26]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 26]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_26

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

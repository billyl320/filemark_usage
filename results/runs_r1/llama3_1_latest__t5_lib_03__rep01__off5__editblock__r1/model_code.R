<<<<<<< analyze_block_6
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 6]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean, na.rm=TRUE)         # [block 6]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_6

<<<<<<< analyze_block_26
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 26]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean, na.rm=TRUE)         # [block 26]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_26

<<<<<<< analyze_block_38
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 38]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 38]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_38

<<<<<<< analyze_block_39
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 39]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 39]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d), cnt=cnt, prop=prop)
>>>>>>> analyze_block_39

<<<<<<< analyze_block_42
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 42]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 42]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz, cnt=cnt, prop=prop)
>>>>>>> analyze_block_42

<<<<<<< analyze_block_54
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 54]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 54]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d), cnt=cnt, prop=prop)
>>>>>>> analyze_block_54

<<<<<<< analyze_block_55
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 55]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 55]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng, cnt=cnt, prop=prop)
>>>>>>> analyze_block_55

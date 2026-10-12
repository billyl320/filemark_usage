```r
<<<<<<< analyze_block_9
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_9
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, median)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_12
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_13
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1) 
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_15
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_15
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

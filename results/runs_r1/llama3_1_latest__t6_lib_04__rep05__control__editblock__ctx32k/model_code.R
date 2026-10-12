<<<<<<< analyze_block_5
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, median)       # [block 5]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 5]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 6]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 6]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_8
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 8]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_11
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 12]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 12]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< analyze_block_86
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 86]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 86]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

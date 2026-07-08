<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 8)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_9
cnt <- sum(d$x1 > 0)                 # [block 9]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 9]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
gm <- tapply(d$y, d$g, median)       # [block 12]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)         # [block 12]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 13]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_15
m <- lm(y ~ x1, data = d)            # [block 15]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

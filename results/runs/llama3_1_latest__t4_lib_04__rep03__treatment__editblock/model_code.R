<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, mean = 5, sd = 2)
x3[sample(seq(1, n, by = 10), replace = FALSE)] <- NA            # inject missingness
>>>>>>> make_data

<<<<<<< analyze_block_6
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) 
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_6

<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_11

<<<<<<< analyze_block_13
m <- lm(y ~ x1, data = d)            # [block 13]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)            # [block 13]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_13

<<<<<<< driver
gm <- tapply(d$y, d$g, median)       # [block 5]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)         # [block 5]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> driver

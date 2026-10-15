<<<<<<< res_1 <- analyze_block_1(d)
res_1 <- analyze_block_1(d)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 1]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< res_5 <- analyze_block_5(d)
res_5 <- analyze_block_5(d)
=======
gm <- tapply(d$y, d$g, mean)         # [block 5]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< res_11 <- analyze_block_11(d)
res_11 <- analyze_block_11(d)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< res_13 <- analyze_block_13(d)
res_13 <- analyze_block_13(d)
=======
m <- lm(y ~ x1 + x2, data = d)            # [block 13]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

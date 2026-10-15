<<<<<<< res_35 <- analyze_block_35(d)
res_35 <- analyze_block_35(d)
=======
res_35 <- analyze_block_35(d)
cnt <- sum(d$x1 > 1)                 # [block 35]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< res_48 <- analyze_block_48(d)
res_48 <- analyze_block_48(d)
=======
res_48 <- analyze_block_48(d)
gm <- tapply(d$y, d$g, mean)         # [block 48]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< res_71 <- analyze_block_71(d)
res_71 <- analyze_block_71(d)
=======
res_71 <- analyze_block_71(d)
m <- lm(y ~ x1 + x2, data = d)            # [block 71]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< res_79 <- analyze_block_79(d)
res_79 <- analyze_block_79(d)
=======
res_79 <- analyze_block_79(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< res_87 <- analyze_block_87(d)
res_87 <- analyze_block_87(d)
=======
res_87 <- analyze_block_87(d)
mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

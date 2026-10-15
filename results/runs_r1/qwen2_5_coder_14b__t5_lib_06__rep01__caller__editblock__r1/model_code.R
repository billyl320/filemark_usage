<<<<<<< 
res_1 <- analyze_block_1(d)
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< 
res_20 <- analyze_block_20(d)
=======
cnt <- sum(d$x1 > 1)                 # [block 20]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< 
res_28 <- analyze_block_28(d)
=======
gm <- tapply(d$y, d$g, mean)         # [block 28]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< 
res_37 <- analyze_block_37(d)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

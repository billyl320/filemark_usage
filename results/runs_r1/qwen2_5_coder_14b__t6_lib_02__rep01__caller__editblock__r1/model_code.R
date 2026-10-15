<<<<<<< res_20 <- analyze_block_20(d)
res_20 <- analyze_block_20(d)
=======
res_20 <- analyze_block_20(d)  # [block 20]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< res_29 <- analyze_block_29(d)
res_29 <- analyze_block_29(d)
=======
res_29 <- analyze_block_29(d)  # [block 29]
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< res_39 <- analyze_block_39(d)
res_39 <- analyze_block_39(d)
=======
res_39 <- analyze_block_39(d)  # [block 39]
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< res_47 <- analyze_block_47(d)
res_47 <- analyze_block_47(d)
=======
res_47 <- analyze_block_47(d)  # [block 47]
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< res_61 <- analyze_block_61(d)
res_61 <- analyze_block_61(d)
=======
res_61 <- analyze_block_61(d)  # [block 61]
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

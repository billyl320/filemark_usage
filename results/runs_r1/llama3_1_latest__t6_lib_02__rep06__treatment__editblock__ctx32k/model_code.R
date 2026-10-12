<<<<<<< analyze_block_20
m <- lm(y ~ x1 + x2, data = d)
=======
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))

<<<<<<< analyze_block_29
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

<<<<<<< analyze_block_39
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

<<<<<<< analyze_block_47
gm <- tapply(d$y, d$g, median)
>>>>>>> REPLACE
counts <- table(d$g)
list(gm = gm, counts = counts)

<<<<<<< analyze_block_61
mu <- mean(d$x3)
>>>>>>> REPLACE
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

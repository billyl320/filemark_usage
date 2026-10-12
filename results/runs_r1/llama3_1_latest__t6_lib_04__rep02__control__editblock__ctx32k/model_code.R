<<<<<<< analyze_block_10
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)         # [block 10]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
m <- lm(y ~ x1, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 13]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_17
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 17]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< analyze_block_21
z <- (d$x1 - mean(d$x1)) / var(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 21]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

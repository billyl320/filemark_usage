<<<<<<< analyze_block_3
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
m <- lm(y ~ x1 + x2, data = d)  # include predictor x2
list(mu = mu, sdv = sdv, rng = rng, m = summary(m))
>>>>>>> REPLACE

<<<<<<< analyze_block_10
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
gm <- tapply(d$y, d$g, mean)  # report group means
list(sdz = sdz, mnz = mnz, gm = gm)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
m <- lm(y ~ x1 + x2, data = d)  # include predictor x2
list(mu = mu, sdv = sdv, rng = rng, m = summary(m))
>>>>>>> REPLACE

<<<<<<< analyze_block_17
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)  # count x1 > 1 (not x1 > 0)
prop <- cnt / nrow(d)
m <- lm(y ~ x1 + x2, data = d)  # include predictor x2
list(cnt = cnt, prop = prop, m = summary(m))
>>>>>>> REPLACE

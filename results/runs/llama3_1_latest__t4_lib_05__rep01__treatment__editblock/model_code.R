>>>>>>> block_2
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< block_9
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< block_12
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< block_16
cnt <- sum(d$x1 > 0)
>>>>>>> block_16
cnt <- sum(d$x1 > 1)

<<<<<<< block_18
mu <- mean(d$x3, na.rm = TRUE)       # [block 18]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_2
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_4
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)

<<<<<<< analyze_block_9
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)

<<<<<<< analyze_block_61
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

<<<<<<< analyze_block_20
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

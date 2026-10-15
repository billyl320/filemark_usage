<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_5

<<<<<<< analyze_block_6
m <- lm(y ~ x1, data = d)
>>>>>>> analyze_block_6

<<<<<<< analyze_block_7
mu <- mean(d$x3)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_7

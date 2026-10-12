<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
>>>>>>> REPLACE
mu <- mean(d$x1)
sdz <- sd(d$x1)
list(sdz = sdz, mnz = mu)

<<<<<<< analyze_block_6
cnt <- sum(d$x1 > 1)                 # [block 6]
>>>>>>> REPLACE
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

<<<<<<< analyze_block_3
mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
>>>>>>> REPLACE
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

<<<<<<< analyze_block_21
cnt <- sum(d$x1 > 1)                 # [block 21]
>>>>>>> REPLACE
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

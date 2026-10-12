<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
sdz <- 1
mnz <- mean((d$x1 - mean(d$x1)) / sd(d$x1))
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_10
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 10]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 10]
sdz <- 1
mnz <- mean((d$x1 - mean(d$x1)) / sd(d$x1))
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_3
mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_21
cnt <- sum(d$x1 > 1)                 # [block 21]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 0)                 # [block 21]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

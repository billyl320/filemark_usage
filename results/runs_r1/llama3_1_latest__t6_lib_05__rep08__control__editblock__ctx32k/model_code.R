<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
>>>>>>> REPLACE
mu <- mean(z)
sdz <- sd(z)
list(sdz = sdz, mnz = mu)

<<<<<<< analyze_block_10
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 10]
>>>>>>> REPLACE
mu <- mean(z)
sdz <- sd(z)
list(sdz = sdz, mnz = mu)

<<<<<<< analyze_block_3
mu <- mean(d$x3)                     # [block 3]
>>>>>>> REPLACE

<<<<<<< analyze_block_11
cnt <- sum(d$x1 > 0)                 # [block 11]
>>>>>>> REPLACE
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

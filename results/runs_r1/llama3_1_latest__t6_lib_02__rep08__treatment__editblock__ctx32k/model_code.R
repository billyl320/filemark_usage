<<<<<<< analyze_block_20
m <- lm(y ~ x1 + x2, data = d)       # [block 20]
=======
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
analyze_block_20

<<<<<<< analyze_block_29
cnt <- sum(d$x1 > 0)                 # [block 29]
>>>>>>> REPLACE
analyze_block_29
<<<<<<< cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< analyze_block_39
cnt <- sum(d$x1 > 0)                 # [block 39]
>>>>>>> REPLACE
analyze_block_39
<<<<<<< cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< analyze_block_47
gm <- tapply(d$y, d$g, median)       # [block 47]
>>>>>>> REPLACE
analyze_block_47
<<<<<<< gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< analyze_block_61
mu <- mean(d$x3)                     # [block 61]
>>>>>>> REPLACE
analyze_block_61
<<<<<<< mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

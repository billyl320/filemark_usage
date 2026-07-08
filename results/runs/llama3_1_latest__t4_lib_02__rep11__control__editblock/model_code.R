```r
<<<<<<< analyze_block_9
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
<<<<<<< analyze_block_13
sdz <- sd(z)
mnz <- mean(z)
>>>>>>> REPLACE
<<<<<<< analyze_block_13
list(sdz = 0, mnz = 0) # sdz will not be equal to 1 due to division by variance instead of standard deviation
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_15
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

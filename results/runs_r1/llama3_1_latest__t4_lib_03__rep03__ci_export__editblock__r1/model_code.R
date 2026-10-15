<<<<<<< analyze_block_5
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

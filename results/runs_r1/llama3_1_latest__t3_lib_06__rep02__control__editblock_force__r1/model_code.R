<<<<<<< BLOCK_1
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< BLOCK_2
gm <- tapply(d$y, d$g, median)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< BLOCK_4
z <- (d$x1 - mean(d$x1)) / var(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

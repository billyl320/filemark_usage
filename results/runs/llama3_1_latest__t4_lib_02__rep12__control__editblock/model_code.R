<<<<<<< [block 9]
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< [block 12]
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< [block 13]
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
<<<<<<< [block 18]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< [block 15]
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
<<<<<<< [block 10]
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

```r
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
<<<<<<< [block 13]
sdz <- sd(z)
>>>>>>> REPLACE
<<<<<<< [block 18]
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

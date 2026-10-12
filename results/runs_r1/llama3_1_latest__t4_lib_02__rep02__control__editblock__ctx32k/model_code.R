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
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

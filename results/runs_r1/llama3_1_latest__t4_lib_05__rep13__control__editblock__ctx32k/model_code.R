<<<<<<< [block 7]
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< [block 9]
gm <- tapply(d$y, d$g, median)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< [block 16]
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< [block 3]
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< [block 12]
mu <- mean(d$x3, na.rm = TRUE)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< [block 15]
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< [block 16]
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

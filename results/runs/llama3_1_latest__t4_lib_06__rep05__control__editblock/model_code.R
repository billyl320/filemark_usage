<<<<<<< [block 11]
m <- lm(y ~ x1 + x2, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< [block 5]
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< [block 16]
m <- lm(y ~ x1 + x2, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< [block 7]
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

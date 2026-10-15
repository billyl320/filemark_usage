<<<<<<< [block 1]
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< [block 2]
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

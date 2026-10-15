<<<<<<< [block 2]
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< [block 3]
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< [block 4]
mu <- mean(d$x3)
>>>>>>> REPLACE
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

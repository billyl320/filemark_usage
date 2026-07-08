<<<<<<< BLOCK_11
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< BLOCK_5
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< BLOCK_6
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< BLOCK_7
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

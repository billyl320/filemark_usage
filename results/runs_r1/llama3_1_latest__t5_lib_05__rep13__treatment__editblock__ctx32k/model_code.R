<<<<<<< block_2
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< block_25
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
<<<<<<< block_50
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< block_48
mu <- mean(d$x3)
>>>>>>> REPLACE
<<<<<<< block_53
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

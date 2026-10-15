<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< analyze_block_8
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_21
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

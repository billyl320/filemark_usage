<<<<<<< analyze_block_11
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_16
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_7
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

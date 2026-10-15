<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)
>>>>>>> analyze_block_5
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_6
m <- lm(y ~ x1, data = d)
>>>>>>> analyze_block_6
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_7
mu <- mean(d$x3)
>>>>>>> analyze_block_7
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_7
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)^2
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
mu <- mean(d$x3)

<<<<<<< analyze_block_4
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_5
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
mu <- mean(d$x3)

<<<<<<< analyze_block_9
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_15
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
mu <- mean(d$x3)

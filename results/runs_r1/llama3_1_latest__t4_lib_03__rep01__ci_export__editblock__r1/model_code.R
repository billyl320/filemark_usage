<<<<<<< analyze_block_5
mu <- mean(d$x3)
>>>>>>> analyze_block_5
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)
>>>>>>> analyze_block_6
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)
>>>>>>> analyze_block_9
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> analyze_block_12
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

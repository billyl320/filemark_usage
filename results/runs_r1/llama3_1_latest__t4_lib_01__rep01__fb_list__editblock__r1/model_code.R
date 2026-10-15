<<<<<<< analyze_block_3
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> analyze_block_3

<<<<<<< analyze_block_7
mu <- mean(d$x3)
>>>>>>> analyze_block_7
<<<<<<< mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_7

<<<<<<< analyze_block_15
cnt <- sum(d$x1 > 0)
>>>>>>> analyze_block_15
<<<<<<< cnt <- sum(d$x1 > 1)
>>>>>>> analyze_block_15

<<<<<<< analyze_block_16
m <- lm(y ~ x1, data = d)
>>>>>>> analyze_block_16
<<<<<<< m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_16

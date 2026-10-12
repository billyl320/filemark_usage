<<<<<<< analyze_block_3
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_2
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
m <- lm(y ~ x2, data = d)
>>>>>>> REPLACE
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

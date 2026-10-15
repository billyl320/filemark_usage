<<<<<<< block_1
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< block_20
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< block_28
gm <- tapply(d$y, d$g, median)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< block_37
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

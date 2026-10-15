<<<<<<< block_35
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< block_48
gm <- tapply(d$y, d$g, median)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< block_71
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< block_79
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< block_87
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

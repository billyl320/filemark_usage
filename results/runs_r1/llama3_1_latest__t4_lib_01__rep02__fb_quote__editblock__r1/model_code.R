<<<<<<< gm <- tapply(d$y, d$g, median)       # [block 3]
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< mu <- mean(d$x3)                     # [block 7]
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< cnt <- sum(d$x1 > 0)                 # [block 15]
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< m <- lm(y ~ x1, data = d)            # [block 16]
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< m <- lm(y ~ x1, data = d)
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< gm <- tapply(d$y, d$g, median)
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< m <- lm(y ~ x1, data = d)
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< cnt <- sum(d$x1 > 0)
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

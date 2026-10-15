<<<<<<<
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<<
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<<
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<<
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

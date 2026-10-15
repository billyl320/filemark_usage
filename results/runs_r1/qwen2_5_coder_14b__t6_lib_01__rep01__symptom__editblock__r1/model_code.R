<<<<<<<
  cnt <- sum(d$x1 > 0)
=======
  cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<<
  gm <- tapply(d$y, d$g, median)
=======
  gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<<
  m <- lm(y ~ x1, data = d)
=======
  m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<<
  z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<<
  mu <- mean(d$x3)
=======
  mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

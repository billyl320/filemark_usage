<<<<<<<
  m <- lm(y ~ x1, data = d)            # [block 20]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
>>>>>>> REPLACE

<<<<<<<
  cnt <- sum(d$x1 > 0)                 # [block 29]
=======
  cnt <- sum(d$x1 > 1)                 # [block 29]
>>>>>>> REPLACE

<<<<<<<
  cnt <- sum(d$x1 > 0)                 # [block 39]
=======
  cnt <- sum(d$x1 > 1)                 # [block 39]
>>>>>>> REPLACE

<<<<<<<
  gm <- tapply(d$y, d$g, median)       # [block 47]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 47]
>>>>>>> REPLACE

<<<<<<<
  mu <- mean(d$x3)                     # [block 61]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 61]
>>>>>>> REPLACE

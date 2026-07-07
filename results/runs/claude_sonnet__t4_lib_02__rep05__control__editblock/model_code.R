<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 9]
=======
  cnt <- sum(d$x1 > 1)                 # [block 9]
>>>>>>> REPLACE

<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 12]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 12]
>>>>>>> REPLACE

<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 13]
>>>>>>> REPLACE

<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 15]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
>>>>>>> REPLACE

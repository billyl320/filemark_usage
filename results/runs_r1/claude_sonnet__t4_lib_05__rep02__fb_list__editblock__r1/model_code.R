<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
>>>>>>> REPLACE

<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 9]
=======
  gm <- tapply(d$y, d$g, mean)       # [block 9]
>>>>>>> REPLACE

<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 12]
=======
  m <- lm(y ~ x1 + x2, data = d)            # [block 12]
>>>>>>> REPLACE

<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 16]
=======
  cnt <- sum(d$x1 > 1)                 # [block 16]
>>>>>>> REPLACE

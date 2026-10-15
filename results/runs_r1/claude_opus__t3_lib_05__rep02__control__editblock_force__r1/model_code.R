<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 1]
=======
  cnt <- sum(d$x1 > 1)                 # [block 1]
>>>>>>> REPLACE
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
>>>>>>> REPLACE
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 5]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 5]
>>>>>>> REPLACE

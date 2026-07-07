<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE

<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
>>>>>>> REPLACE

<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 50]
>>>>>>> REPLACE

<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 73]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
>>>>>>> REPLACE

<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 76]
=======
  cnt <- sum(d$x1 > 1)                 # [block 76]
>>>>>>> REPLACE

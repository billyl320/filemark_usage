<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 2]
=======
  cnt <- sum(d$x1 > 1)                 # [block 2]
>>>>>>> REPLACE
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 3]
=======
  m <- lm(y ~ x1 + x2, data = d)            # [block 3]
>>>>>>> REPLACE
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 4]
=======
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 4]
>>>>>>> REPLACE

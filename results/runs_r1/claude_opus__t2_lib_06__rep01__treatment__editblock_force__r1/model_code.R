<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 1]
=======
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
>>>>>>> REPLACE

<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 2]
=======
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 2]
>>>>>>> REPLACE

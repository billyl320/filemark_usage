<<<<<<< SEARCH
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 1]
=======
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 1]
>>>>>>> REPLACE
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE

<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 3]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 3]
>>>>>>> REPLACE

<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 4]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 4]
>>>>>>> REPLACE

<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 5]
=======
  cnt <- sum(d$x1 > 1)                 # [block 5]
>>>>>>> REPLACE

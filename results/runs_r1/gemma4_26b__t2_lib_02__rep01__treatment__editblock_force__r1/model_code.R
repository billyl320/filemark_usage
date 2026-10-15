<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 1]
=======
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 1]
>>>>>>> REPLACE

<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 2]
=======
  gm <- tapply(d$y, d$g, mean)       # [block 2]
>>>>>>> REPLACE

```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 9]
=======
  cnt <- sum(d$x1 > 1)                 # [block 9]
>>>>>>> REPLACE
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 12]
=======
  gm <- tapply(d$y, d$g, mean)       # [block 12]
>>>>>>> REPLACE
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$

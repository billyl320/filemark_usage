```r
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
>>>>>>> REPLACE
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 5]
=======

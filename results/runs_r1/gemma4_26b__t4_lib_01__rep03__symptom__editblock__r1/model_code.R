```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 3]
=======
  gm <- tapply(d$y, d$g, mean)       # [block 3]
>>>>>>> REPLACE
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 7]
=======
  mu <- mean(d$x3, na.rm

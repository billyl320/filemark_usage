```r
<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 5]
=======
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
>>>>>>> REPLACE
<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 6]


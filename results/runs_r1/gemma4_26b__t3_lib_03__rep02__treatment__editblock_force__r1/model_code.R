<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 1]
=======
  gm <- tapply(d$y, d$g, mean)       # [block 1]
>>>>>> REPLACE
<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
>>>>>> REPLACE
<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 5]
=======
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
>>>>>> REPLACE

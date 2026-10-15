<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 3]
  counts <- table(d$g)
=======
  gm <- tapply(d$y, d$g, mean)       # [block 3]
  counts <- table(d$g)
>>>>>> REPLACE
<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 4]
  sdz <- sd(z)
=======
  z <- d$x1 / sd(d$x1) # [block 4]
  sdz <- sd(z)
>>>>>> REPLACE
<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 5]
  prop <- cnt / nrow(d)
=======
  cnt <- sum(d$x1 > 1)                 # [block 5]
  prop <- cnt / nrow(d)
>>>>>> REPLACE

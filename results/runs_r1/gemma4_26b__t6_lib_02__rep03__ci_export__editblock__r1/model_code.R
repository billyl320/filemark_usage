```r
<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 20]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
>>>>>> REPLACE
<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 29]
=======
  cnt <- sum(d$x1 > 1)                 # [block 29]
>>>>>> REPLACE
<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 39]
=======
  cnt <- sum(d$x1 > 1)                 # [block 39]
>>>>>> REPLACE
<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       

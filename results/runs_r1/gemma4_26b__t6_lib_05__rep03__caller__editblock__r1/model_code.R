```r
<<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>>> REPLACE

<<<<<<<< SEARCH
  z <- (d$

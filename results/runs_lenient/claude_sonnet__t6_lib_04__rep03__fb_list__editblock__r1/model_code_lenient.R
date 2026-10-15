```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 5]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 5]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 33]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 77]
=======
  cnt <- sum(d$x1 > 1)                 # [block 77]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 86]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 86]
>>>>>>> REPLACE
```

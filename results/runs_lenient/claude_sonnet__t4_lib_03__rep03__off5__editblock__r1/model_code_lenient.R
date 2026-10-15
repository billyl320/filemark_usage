```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 5]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 6]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 6]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 9]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 12]
>>>>>>> REPLACE
```

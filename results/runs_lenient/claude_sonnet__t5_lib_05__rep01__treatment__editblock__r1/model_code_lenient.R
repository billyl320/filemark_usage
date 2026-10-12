```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 48]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 48]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 50]
>>>>>>> REPLACE
```

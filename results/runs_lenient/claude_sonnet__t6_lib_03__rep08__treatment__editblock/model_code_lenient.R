```r
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 2]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 5]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 44]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 89]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 89]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 95]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 1]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 5]
=======
  cnt <- sum(d$x1 > 1)                 # [block 5]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 6]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 7]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
>>>>>>> REPLACE
```

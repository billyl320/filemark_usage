```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 3]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 3]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 7]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 15]
=======
  cnt <- sum(d$x1 > 1)                 # [block 15]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 16]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
>>>>>>> REPLACE
```

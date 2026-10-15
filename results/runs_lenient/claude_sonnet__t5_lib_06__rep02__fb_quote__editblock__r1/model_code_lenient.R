```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 1]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 20]
=======
  cnt <- sum(d$x1 > 1)                 # [block 20]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 28]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 28]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 37]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
>>>>>>> REPLACE
```

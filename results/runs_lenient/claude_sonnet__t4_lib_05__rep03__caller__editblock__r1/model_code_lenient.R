```r
<<<<<<< SEARCH
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 9]
=======
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 9]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 12]
=======
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 16]
=======
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 16]
>>>>>>> REPLACE
```

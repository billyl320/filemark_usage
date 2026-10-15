```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 35]
=======
  cnt <- sum(d$x1 > 1)                 # [block 35]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 48]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 48]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_72 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 72]
=======
analyze_block_72 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 72] lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
```

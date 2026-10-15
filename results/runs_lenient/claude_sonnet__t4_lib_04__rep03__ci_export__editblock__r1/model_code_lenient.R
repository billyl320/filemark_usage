```r
<<<<<<< SEARCH
analyze_block_1 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
=======
analyze_block_1 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 1]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 5]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 5]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_11 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
analyze_block_11 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 13]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
>>>>>>> REPLACE
```

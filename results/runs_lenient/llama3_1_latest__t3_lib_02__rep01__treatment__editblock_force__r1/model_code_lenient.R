```r
>>>>>>> SEARCH
mu <- mean(d$x3, na.rm = TRUE)         # [block 1]
<<<<<<<< REPLACE
mu <- mean(d$x3, na.rm = TRUE)
```

```r
<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 3]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 3]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 4]
=======
cnt <- sum(d$x1 > 1)                # [block 4]
>>>>>>> REPLACE
```

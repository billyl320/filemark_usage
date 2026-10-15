```r
>>>>>>> SEARCH
gm <- tapply(d$y, d$g, mean)         # [block 3]
<<<<<<< REPLACE
gm <- tapply(d$y, d$g, median)       # [block 3]

>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 4]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 5]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE
```

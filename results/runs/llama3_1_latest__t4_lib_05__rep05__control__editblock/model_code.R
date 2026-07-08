```r
<<<<<<< [block 7]
m <- lm(y ~ x1 + x2, data = d)
=======
m <- lm(y ~ x1 + x2, data = d) # include x2 in the linear model
>>>>>>> REPLACE

<<<<<<< [block 9]
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean) # compute group means of y by g (mean, not median)
>>>>>>> REPLACE

<<<<<<< [block 17]
m <- lm(y ~ x1 + x2, data = d)
=======
m <- lm(y ~ x1 + x2, data = d) # include x2 in the linear model
>>>>>>> REPLACE

<<<<<<< [block 16]
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
======= 
cnt <- sum(d$x1 > 1) # count observations with x1 > 1 (not > 0)
>>>>>>> REPLACE

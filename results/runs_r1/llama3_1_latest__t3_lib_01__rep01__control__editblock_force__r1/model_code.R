# Current block [block 3]
<<<<<<< gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)         # group means of y by g
>>>>>>> REPLACE

# Current block [block 4]
<<<<<<< z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # standardize x1 to unit variance
>>>>>>> REPLACE

# Current block [block 5]
<<<<<<< cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)                # count observations with x1 > 1
>>>>>>> REPLACE

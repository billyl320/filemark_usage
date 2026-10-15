<<<<<<< [block 7]
m <- lm(y ~ x1 + x2, data = d)
=======
m <- lm(y ~ x1 + x2, data = d) # added predictor x2
>>>>>>> REPLACE

<<<<<<< [block 9]
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean) # changed to group means
>>>>>>> REPLACE

<<<<<<< [block 12]
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d) # added predictor x2
>>>>>>> REPLACE

<<<<<<< [block 16]
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1) # corrected threshold
>>>>>>> REPLACE

<<<<<<< [block 2]
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< [block 9]
gm <- tapply(d$y, d$g, median)       # [block 9]
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< [block 12]
m <- lm(y ~ x1, data = d)            # [block 12]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< [block 16]
cnt <- sum(d$x1 > 0)                 # [block 16]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

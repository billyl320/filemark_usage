<<<<<<<
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<<
gm <- tapply(d$y, d$g, median)       # [block 5]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<<
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<<
m <- lm(y ~ x1, data = d)            # [block 13]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

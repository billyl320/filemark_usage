<<<<<<< gm <- tapply(d$y, d$g, median)       # [block 1]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

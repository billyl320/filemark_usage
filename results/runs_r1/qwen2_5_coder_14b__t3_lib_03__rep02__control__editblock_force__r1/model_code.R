<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
sdz <- sd(z)
mnz <- mean(z)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
sdz <- sd(z)
mnz <- mean(z)
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 5]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
>>>>>>> REPLACE

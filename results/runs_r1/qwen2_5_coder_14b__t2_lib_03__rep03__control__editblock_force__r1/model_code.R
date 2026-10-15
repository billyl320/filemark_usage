<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 1]
=======
gm <- tapply(d$y, d$g, mean)         # [block 1]
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
sdz <- sd(z)
mnz <- mean(z)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 2]
sdz <- 1
mnz <- 0
>>>>>>> REPLACE

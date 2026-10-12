<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 5]
=======
gm <- tapply(d$y, d$g, mean)         # [block 5]
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 77]
=======
cnt <- sum(d$x1 > 1)                 # [block 77]
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 86]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 86]
>>>>>>> REPLACE

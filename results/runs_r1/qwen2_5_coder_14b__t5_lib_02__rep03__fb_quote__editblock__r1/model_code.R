<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 29]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 41]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 44]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 47]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

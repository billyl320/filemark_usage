<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

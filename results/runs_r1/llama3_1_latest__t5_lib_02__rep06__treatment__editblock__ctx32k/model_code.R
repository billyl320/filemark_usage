<<<<<<< analyze_block_29
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< analyze_block_41
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_44
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< analyze_block_47
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

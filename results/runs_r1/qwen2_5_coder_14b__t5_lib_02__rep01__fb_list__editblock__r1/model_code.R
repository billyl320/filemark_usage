<<<<<<< analyze_block_29
cnt <- sum(d$x1 > 0)                 # [block 29]
=======
cnt <- sum(d$x1 > 1)                 # [block 29]
>>>>>>> REPLACE

<<<<<<< analyze_block_41
mu <- mean(d$x3)                     # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_47
gm <- tapply(d$y, d$g, median)       # [block 47]
=======
gm <- tapply(d$y, d$g, mean)         # [block 47]
>>>>>>> REPLACE

<<<<<<< analyze_block_1
gm <- tapply(d$y, d$g, median)       # [block 1]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_2
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_2

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_5

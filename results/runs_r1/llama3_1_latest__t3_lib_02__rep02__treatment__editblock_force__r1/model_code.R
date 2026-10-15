<<<<<<< analyze_block_1
mu <- mean(d$x3)                     # [block 1]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_3
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 3]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_3

<<<<<<< analyze_block_4
cnt <- sum(d$x1 > 0)                 # [block 4]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> analyze_block_4

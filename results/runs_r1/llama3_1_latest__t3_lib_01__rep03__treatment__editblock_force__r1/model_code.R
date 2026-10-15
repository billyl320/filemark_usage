<<<<<<< analyze_block_3
gm <- tapply(d$y, d$g, median)       # [block 3]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> analyze_block_3

<<<<<<< analyze_block_4
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 4]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_4

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)                 # [block 5]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> analyze_block_5

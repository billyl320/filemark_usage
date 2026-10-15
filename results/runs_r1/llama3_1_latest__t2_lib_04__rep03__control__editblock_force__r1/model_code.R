<<<<<<< analyze_block_1
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_2
  cnt <- sum(d$x1 > 0)                 # [block 2]
>>>>>>> REPLACE
=======
  cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_25
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_50
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_73
mu <- mean(d$x3)                     # [block 73]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_76
cnt <- sum(d$x1 > 0)                 # [block 76]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

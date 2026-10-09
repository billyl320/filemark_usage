<<<<<<< analyze_block_7
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 7]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 7]
>>>>>>> REPLACE

<<<<<<< analyze_block_25
mu <- mean(d$x3)                     # [block 25]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
>>>>>>> REPLACE

<<<<<<< analyze_block_44
m <- lm(y ~ x1, data = d)            # [block 44]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 44]
>>>>>>> REPLACE

<<<<<<< analyze_block_70
mu <- mean(d$x3)                     # [block 70]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 70]
>>>>>>> REPLACE

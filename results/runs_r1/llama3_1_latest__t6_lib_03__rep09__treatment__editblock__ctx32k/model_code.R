<<<<<<< analyze_block_2
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
>>>>>>> REPLACE

<<<<<<< analyze_block_44
m <- lm(y ~ x1, data = d)            # [block 44]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 44]
>>>>>>> REPLACE

<<<<<<< analyze_block_89
m <- lm(y ~ x1, data = d)            # [block 89]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 89]
>>>>>>> REPLACE

<<<<<<< analyze_block_95
mu <- mean(d$x3)                     # [block 95]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
>>>>>>> REPLACE

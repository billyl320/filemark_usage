<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)       # [block 6]
>>>>>>> REPLACE
<<<<<<< analyze_block_11
gm <- tapply(d$y, d$g, mean)         # [block 11]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)            # [block 9]
>>>>>>> REPLACE
<<<<<<< analyze_block_14
m <- lm(y ~ x1 + x2, data = d)       # [block 14]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
>>>>>>> REPLACE
<<<<<<< analyze_block_17
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)       # [block 6]
>>>>>>> REPLACE
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)            # [block 9]
>>>>>>> REPLACE
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
>>>>>>> REPLACE
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

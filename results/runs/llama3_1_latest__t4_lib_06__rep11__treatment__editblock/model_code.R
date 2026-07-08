<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)                 # [block 5]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_6
m <- lm(y ~ x1, data = d)            # [block 6]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_7
mu <- mean(d$x3)                     # [block 7]
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

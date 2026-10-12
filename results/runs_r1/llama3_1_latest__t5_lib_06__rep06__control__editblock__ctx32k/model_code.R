<<<<<<< analyze_block_6
m <- lm(y ~ x1, data = d)            # [block 6]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 6]
>>>>>>> REPLACE

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)                 # [block 5]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_28
gm <- tapply(d$y, d$g, median)       # [block 28]
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_37
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

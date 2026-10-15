<<<<<<< analyze_block_7
m <- lm(y ~ x1, data = d)            # [block 7]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_9
gm <- tapply(d$y, d$g, median)       # [block 9]
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_17
m <- lm(y ~ x1, data = d)            # [block 12]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_16
cnt <- sum(d$x1 > 0)                 # [block 16]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_4
gm <- tapply(d$y, d$g, mean)         # [block 4]
>>>>>>> REPLACE

<<<<<<< analyze_block_12
m <- lm(y ~ x1, data = d)            # [block 12]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
cnt <- sum(d$x1 > 1)                 # [block 6]
>>>>>>> REPLACE

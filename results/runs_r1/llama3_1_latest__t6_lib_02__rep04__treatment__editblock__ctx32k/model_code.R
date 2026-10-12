<<<<<<< analyze_block_20
m <- lm(y ~ x1 + x2, data = d)       # [block 20]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_29
cnt <- sum(d$x1 > 0)                 # [block 29]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< analyze_block_39
cnt <- sum(d$x1 > 0)                 # [block 39]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< analyze_block_47
gm <- tapply(d$y, d$g, median)       # [block 47]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_61
mu <- mean(d$x3)                     # [block 61]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

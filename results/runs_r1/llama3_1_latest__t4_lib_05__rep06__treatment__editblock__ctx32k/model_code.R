<<<<<<< make_data
x3[seq(1, n, by = 5)] <- NA            # inject missingness
=======
x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_9
gm <- tapply(d$y, d$g, median)       # [block 9]
=======
gm <- tapply(d$y, d$g, mean)         # [block 9]
>>>>>>> REPLACE

<<<<<<< analyze_block_12
m <- lm(y ~ x1, data = d)            # [block 12]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 12]
>>>>>>> REPLACE

<<<<<<< analyze_block_16
cnt <- sum(d$x1 > 0)                 # [block 16]
=======
cnt <- sum(d$x1 > 1)                 # [block 16]
>>>>>>> REPLACE

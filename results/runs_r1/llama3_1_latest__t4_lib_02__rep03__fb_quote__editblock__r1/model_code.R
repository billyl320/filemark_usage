<<<<<<< make_data
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3[seq(1, n, by = 5)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_9
cnt <- sum(d$x1 > 0)                 # [block 9]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_12
gm <- tapply(d$y, d$g, median)       # [block 12]
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_13
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< analyze_block_15
m <- lm(y ~ x1, data = d)            # [block 15]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

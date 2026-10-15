<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, mean = 5, sd = 2)
>>>>>>> REPLACE

<<<<<<< analyze_block_1
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
gm <- tapply(d$y, d$g, median)       # [block 5]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
m <- lm(y ~ x1, data = d)            # [block 13]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

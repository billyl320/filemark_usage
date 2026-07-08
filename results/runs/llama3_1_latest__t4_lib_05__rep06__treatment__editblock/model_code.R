<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, mean = 5, sd = 2)
>>>>>>> REPLACE

<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_9
gm <- tapply(d$y, d$g, median)       # [block 9]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
m <- lm(y ~ x1, data = d)            # [block 12]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_16
cnt <- sum(d$x1 > 0)                 # [block 16]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

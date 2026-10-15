<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, 5, 2); x3[seq(1, n, by = 10)] <- NA
>>>>>>> REPLACE

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)       # [block 6]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)            # [block 9]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

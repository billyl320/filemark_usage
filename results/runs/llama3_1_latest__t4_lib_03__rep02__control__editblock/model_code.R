<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA
mu_x3 <- mean(x3, na.rm = TRUE)
x3 <- x3 / mu_x3 * (sd(x3, na.rm = TRUE))
>>>>>>> REPLACE

<<<<<<< analyze_block_1
gm <- tapply(d$y, d$g, median)       # [block 6]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_4
m <- lm(y ~ x1 + x2, data = d)       # [block 14]
>>>>>>> REPLACE

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
>>>>>>> REPLACE

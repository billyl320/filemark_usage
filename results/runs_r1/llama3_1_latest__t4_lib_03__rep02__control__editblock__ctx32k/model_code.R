<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA
mu_x3 <- mean(x3, na.rm = TRUE)           # [block 1]
>>>>>>> REPLACE

<<<<<<< analyze_block_1
gm <- tapply(d$y, d$g, median)       # [block 6]
=======
gm <- tapply(d$y, d$g, mean)         # [block 6]
>>>>>>> REPLACE

<<<<<<< analyze_block_4
m <- lm(y ~ x1 + x2, data = d)       # [block 14]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]

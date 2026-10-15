<<<<<<< MAKE_DATA
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, mean = 5, sd = 2)
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_1
m <- lm(y ~ x1 + x2, data = d)       # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d, na.action = na.omit)       # [block 1]
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_3
gm <- tapply(d$y, d$g, median)       # [block 3]
=======
gm <- tapply(d$y, d$g, mean)         # [block 3]
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_7
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
>>>>>>> REPLACE

<<<<<<< DRIVER
res_15 <- analyze_block_15(d)
>>>>>>> REPLACE
x1 > 0 should be x1 > 1
res_15 <- analyze_block_15(d)

<<<<<<< ANALYZE_BLOCK_16
m <- lm(y ~ x1, data = d)            # [block 16]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

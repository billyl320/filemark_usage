<<<<<<< MAKE_DATA
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, 5, 2); x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> REPLACE_MAKE_DATA

<<<<<<< ANALYZE_BLOCK_1
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)            # [block 1]
>>>>>>> REPLACE_ANALYZE_BLOCK_1

<<<<<<< ANALYZE_BLOCK_2
mu <- mean(d$x3)
>>>>>>> REPLACE_ANALYZE_BLOCK_2
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< MAKE_DATA
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, 5, 2); x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_1
mu <- mean(d$x3)                     # [block 1]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_2
gm <- tapply(d$y, d$g, median)       # [block 2]
>>>>>>> REPLACE
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

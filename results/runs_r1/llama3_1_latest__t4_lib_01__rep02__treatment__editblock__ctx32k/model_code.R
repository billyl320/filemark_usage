<<<<<<< MAKE_DATA
x3 <- rnorm(n)
=======
x3 <- rnorm(n, 5, 2)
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

<<<<<<< ANALYZE_BLOCK_15
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)                 # [block 15]
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_16
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 16]
>>>>>>> REPLACE

<<<<<<< MAKE_DATA
x3 <- rnorm(n)
=======
x3 <- rnorm(n, 5, 2)
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_3
gm <- tapply(d$y, d$g, median)       
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< ANALYZE_BLOCK_7
mu <- mean(d$x3)                     
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< ANALYZE_BLOCK_15
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< ANALYZE_BLOCK_1
m <- lm(y ~ x1 + x2, data = d)       
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< ANALYZE_BLOCK_18
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

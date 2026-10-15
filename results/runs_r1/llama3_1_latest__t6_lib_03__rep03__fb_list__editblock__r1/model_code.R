<<<<<<< make_data
x3 <- rnorm(n)
=======
x3 <- rnorm(n, 5, 2)
>>>>>>> REPLACE

<<<<<<< analyze_block_1
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_7
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 7]
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< analyze_block_5
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_4
m <- lm(y ~ x1 + x2, data = d)       # [block 4]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_9
m <- lm(y ~ x1 + x2, data = d)       # [block 9]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_15
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> make_data

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_5

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)       # [block 6]
counts <- table(d$g)
=======
gm <- tapply(d$y, d$g, mean)         # [block 6]
counts <- table(d$g)
>>>>>>> analyze_block_6

<<<<<<< analyze_block_4
m <- lm(y ~ x1 + x2, data = d)       # [block 14]
>>>>>>> analyze_block_9
m <- lm(y ~ x1 + x2, data = d)       # [block 14]

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> analyze_block_7
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<<<<<<<<<<<<

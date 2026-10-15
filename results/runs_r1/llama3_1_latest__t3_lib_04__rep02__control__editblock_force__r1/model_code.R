<<<<<<< make_data
x2 <- runif(n, -1, 1)
=======
x2 <- runif(n, -5, 5)
>>>>>>> make_data

<<<<<<< analyze_block_2
cnt <- sum(d$x1 > 0)                 # [block 2]
>>>>>>> analyze_block_2
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_3
m <- lm(y ~ x1, data = d)            # [block 3]
>>>>>>> analyze_block_3
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_4
mu <- mean(d$x3)                     # [block 4]
>>>>>>> analyze_block_4
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, mean = 5, sd = 2)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_25
mu <- mean(d$x3)                     # [block 25]
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_38
cnt <- sum(d$x1 > 0)                 # [block 38]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_53
cnt <- sum(d$x1 > 0)                 # [block 53]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

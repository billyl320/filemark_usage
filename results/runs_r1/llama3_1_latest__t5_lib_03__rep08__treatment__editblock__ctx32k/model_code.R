<<<<<<< make_data
x3 <- rnorm(n)
=======
x3 <- rnorm(n, sd = 2) # [block 5]
>>>>>>> REPLACE

<<<<<<< analyze_block_25
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
>>>>>>> REPLACE

<<<<<<< analyze_block_38
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)                 # [block 38]
>>>>>>> REPLACE

<<<<<<< analyze_block_53
cnt <- sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)                 # [block 53]
>>>>>>> REPLACE

<<<<<<< make_data
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3[seq(2, n, by = 10)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_2
cnt <- sum(d$x1 > 0)                 # [block 2]
=======
cnt <- sum(d$x1 > 1)                 # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_3
m <- lm(y ~ x1, data = d)            # [block 3]
=======
m <- lm(y ~ x1 + x2, data = d)        # [block 3]
>>>>>>> REPLACE

<<<<<<< analyze_block_4
mu <- mean(d$x3)                     # [block 4]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 4]
>>>>>>> REPLACE

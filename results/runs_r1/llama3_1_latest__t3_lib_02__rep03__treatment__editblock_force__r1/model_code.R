<<<<<<< make_data
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3[seq(1, n, by = 10)] <- NA; x3[sample(n, 10)] <- NA  # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_1
mu <- mean(d$x3)                     # [block 1]
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_3
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 3]
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< analyze_block_4
cnt <- sum(d$x1 > 0)                 # [block 4]
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

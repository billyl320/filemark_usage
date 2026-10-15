<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_25
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 25]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_38
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 38]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_53
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 53]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

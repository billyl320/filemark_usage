<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x3 <- x3 + runif(n)                      # add some noise to non-missing values
>>>>>>> REPLACE

<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)       # include x2 in the linear model
>>>>>>> REPLACE

<<<<<<< analyze_block_2
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)        # compute mean with na.rm = TRUE
>>>>>>> REPLACE

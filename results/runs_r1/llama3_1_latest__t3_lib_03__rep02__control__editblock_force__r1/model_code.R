<<<<<<< MAKE_DATA
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, 5, 2); x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_1
gm <- tapply(d$y, d$g, median)       # [block 1]
=======
gm <- tapply(d$y, d$g, mean)        # compute group means of y by g (mean, not median)
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_2
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
>>>>>>> REPLACE
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # standardize x1 by dividing by sd(x1)
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_5
mu <- mean(d$x3)                     # [block 5]
>>>>>>> REPLACE
=======
mu <- mean(d$x3, na.rm = TRUE)      # compute the mean of x3 with na.rm = TRUE so it is not NA
>>>>>>> REPLACE

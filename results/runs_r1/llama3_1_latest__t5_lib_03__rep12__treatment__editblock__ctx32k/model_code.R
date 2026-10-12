<<<<<<< make_data
x3 <- rnorm(n)
=======
x3 <- rnorm(n, 5, 2)  # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_25
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)  # [block 25]
>>>>>>> REPLACE

<<<<<<< analyze_block_38
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_53
prop <- cnt / nrow(d)
>>>>>>> REPLACE
prop <- cnt / nrow(d)

<<<<<<< analyze_block_55
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

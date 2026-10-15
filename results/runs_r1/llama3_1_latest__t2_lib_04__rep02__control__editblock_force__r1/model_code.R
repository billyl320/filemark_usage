<<<<<<< MAKE_DATA
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x4 <- as.numeric(rpois(n, 3))
>>>>>>> MAKE_DATA

<<<<<<< ANALYZE_BLOCK_1
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> ANALYZE_BLOCK_1

<<<<<<< ANALYZE_BLOCK_2
cnt <- sum(d$x1 > 0)                 # [block 2]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> ANALYZE_BLOCK_2

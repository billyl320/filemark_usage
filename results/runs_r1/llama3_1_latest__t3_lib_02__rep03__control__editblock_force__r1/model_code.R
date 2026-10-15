<<<<<<< MAKE_DATA
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA
mu_x3 <- mean(x3, na.rm = TRUE)
x3[x3 == mu_x3] <- NA
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_3
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 3]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
z <- d$x1 / sd(d$x1)

<<<<<<< ANALYZE_BLOCK_4
cnt <- sum(d$x1 > 0)                 # [block 4]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

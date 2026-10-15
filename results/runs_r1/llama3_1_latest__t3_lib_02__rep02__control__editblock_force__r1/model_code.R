<<<<<<< MAKE_DATA
x3 <- rnorm(n, 5, 2)
=======
x3 <- rnorm(n, 5, 2); x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< ANALYZE_BLOCK_1
mu <- mean(d$x3)                     # [block 1]
>>>>>>> REPLACE
---
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< ANALYZE_BLOCK_3
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 3]
>>>>>>> REPLACE
---
z <- d$x1 / sd(d$x1)

<<<<<<< ANALYZE_BLOCK_4
cnt <- sum(d$x1 > 0)                 # [block 4]
>>>>>>> REPLACE
---
cnt <- sum(d$x1 > 1)

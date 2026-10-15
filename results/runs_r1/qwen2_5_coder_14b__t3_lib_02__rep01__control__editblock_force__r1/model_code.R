<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 1]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 1]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 3]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 3]
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 4]
=======
cnt <- sum(d$x1 > 1)                 # [block 4]
>>>>>>> REPLACE

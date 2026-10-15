<<<<<<< BLOCK 2
res_2 <- analyze_block_2(d)
=======
res_2 <- analyze_block_7(d)
>>>>>>> REPLACE

<<<<<<< BLOCK 25
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< BLOCK 50
res_50 <- analyze_block_50(d)
=======
res_50 <- analyze_block_55(d)
>>>>>>> REPLACE

<<<<<<< BLOCK 73
mu <- mean(d$x3)                     # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< BLOCK 76
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

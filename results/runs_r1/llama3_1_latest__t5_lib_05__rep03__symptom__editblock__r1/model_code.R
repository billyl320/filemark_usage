<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
>>>>>>> REPLACE
mu_x1 <- mean(d$x1)
sigma_x1 <- sd(d$x1)
z <- (d$x1 - mu_x1) / sigma_x1

<<<<<<< analyze_block_3
mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
>>>>>>> REPLACE
mu_x3 <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_40
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
sd_z <- sd(z)
mn_z <- mean(z)
list(sdz = sd_z, mnz = mn_z)

<<<<<<< analyze_block_43
mu <- mean(d$x3)                     # [block 43]
>>>>>>> REPLACE
mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_50
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
>>>>>>> REPLACE
sigma_x1_squared <- var(d$x1)
z <- (d$x1 - mu_x1) / sqrt(sigma_x1_squared)

<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 0, 2) # changed mean to 0
x3[seq(1, n, by = 10)] <- NA            # inject missingness
>>>>>>> make_data

<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d) # added predictor x2
>>>>>>> analyze_block_2

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_5
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< analyze_block_8
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_8
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

<<<<<<< analyze_block_25
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
>>>>>>> analyze_block_25
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< analyze_block_30
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  
>>>>>>> analyze_block_30
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< analyze_block_40
z <- (d$x1 - mean(d$x1)) / sd(d$x1) 
>>>>>>> analyze_block_40
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< analyze_block_48
mu <- mean(d$x3)  
>>>>>>> analyze_block_48
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

<<<<<<< analyze_block_50
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
>>>>>>> analyze_block_50
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< make_data
x1 <- rnorm(n)
x2 <- runif(n, -1, 1)
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x4 <- as.numeric(rpois(n, 3))
g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
data.frame(y, x1, x2, x3, x4, g)
=======
x1 <- rnorm(n)
x2 <- runif(n, -1, 1)
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x4 <- as.numeric(rpois(n, 3))
g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
data.frame(y, x1, x2, x3, x4, g)
>>>>>>> make_data

<<<<<<< analyze_block_20
cnt <- sum(d$x1 > 0)                 # [block 20]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 20]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_20

<<<<<<< analyze_block_37
mu <- mean(d$x3)                     # [block 37]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_37

<<<<<<< analyze_block_59
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_59

<<<<<<< analyze_block_65
cnt <- sum(d$x1 > 0)                 # [block 65]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 65]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_65

<<<<<<< analyze_block_92
mu <- mean(d$x3)                     # [block 92]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_92

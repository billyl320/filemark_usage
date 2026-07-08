# analyze_block_20
res_20 <- analyze_block_20(d)
cnt <- sum(d$x1 > 1)                 # [block 20]
list(cnt = cnt)

# analyze_block_37
res_37 <- analyze_block_37(d)
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

# analyze_block_59
res_59 <- analyze_block_59(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

# analyze_block_65
res_65 <- analyze_block_65(d)
cnt <- sum(d$x1 > 1)                 # [block 65]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# analyze_block_92
res_92 <- analyze_block_92(d)
mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

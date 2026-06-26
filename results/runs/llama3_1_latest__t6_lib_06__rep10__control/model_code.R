# Analyze block 60
res_60 <- analyze_block_60(d)
res_60$cnt <- sum(d$x1 > 1)

# Analyze block 57
res_57 <- analyze_block_57(d)
res_57$mu <- mean(d$x3, na.rm = TRUE)

# Analyze block 59
res_59 <- analyze_block_59(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
res_59$sdz <- sd(z)
res_59$mnz <- mean(z)

# Analyze block 60
res_60 <- analyze_block_60(d)
res_60$cnt <- sum(d$x1 > 1)

# Analyze block 57
res_57 <- analyze_block_57(d)
res_57$mu <- mean(d$x3, na.rm = TRUE)

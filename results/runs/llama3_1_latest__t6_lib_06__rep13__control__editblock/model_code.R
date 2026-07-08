# Analyze block 60
res_60 <- analyze_block_60(d)
res_60$cnt <- sum(d$x1 > 1)

# Analyze block 57
res_57 <- analyze_block_57(d)
res_57$mu <- mean(d$x3, na.rm = TRUE)

# Analyze block 64
res_64 <- analyze_block_64(d)
res_64$sdz <- 1

# Analyze block 65
res_65 <- analyze_block_65(d)
res_65$cnt <- sum(d$x1 > 1)

# Analyze block 92
res_92 <- analyze_block_92(d)
res_92$mu <- mean(d$x3, na.rm = TRUE)

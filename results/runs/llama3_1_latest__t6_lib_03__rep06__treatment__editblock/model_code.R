# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 2
res_2 <- analyze_block_2(d)

# Analyze block 5
res_5 <- analyze_block_5(d)

# Analyze block 44
m <- lm(y ~ x1 + x2, data = d)            # [block 44]
res_44 <- analyze_block_44(d)

# Analyze block 89
m <- lm(y ~ x1 + x2, data = d)            # [block 89]
res_89 <- analyze_block_89(d)

# Analyze block 95
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_95 <- analyze_block_95(d)

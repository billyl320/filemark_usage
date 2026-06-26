# ---- driver ----
set.seed(42)
d <- make_data()

# Change in block 2
res_2 <- analyze_block_2(d)
m <- lm(y ~ x1 + x2, data = d)            # [block 2]
res_2 <- list(m = m)

# Change in blocks 25 and 50
res_26 <- analyze_block_26(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
res_26 <- list(z = z)

res_51 <- analyze_block_51(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 50]
res_51 <- list(z = z)

# Change in block 73
res_74 <- analyze_block_74(d)
mu <- mean(d$x3, na.rm = TRUE)            # [block 73]
res_74 <- list(mu = mu)

# Change in block 76
res_77 <- analyze_block_77(d)
cnt <- sum(d$x1 > 1)                      # [block 76]
res_77 <- list(cnt = cnt)

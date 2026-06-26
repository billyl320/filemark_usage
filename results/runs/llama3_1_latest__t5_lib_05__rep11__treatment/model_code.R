# ---- driver ----
set.seed(42)
d <- make_data()

# Block 2: Fit linear model with both predictors
m <- lm(y ~ x1 + x2, data = d)            # [block 2]
res_2 <- analyze_block_2(d)

# Block 25: Standardize x1 to have unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
sdz <- sd(z)
mnz <- mean(z)
res_25 <- list(sdz = sdz, mnz = mnz)

# Block 48: Calculate average of x3
mu <- mean(d$x3, na.rm = TRUE)            # [block 48]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_48 <- list(mu = mu, sdv = sdv, rng = rng)

# Block 50: Standardize x1 to have unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 50]
sdz <- sd(z)
mnz <- mean(z)
res_50 <- list(sdz = sdz, mnz = mnz)

# Rest of the code remains the same...

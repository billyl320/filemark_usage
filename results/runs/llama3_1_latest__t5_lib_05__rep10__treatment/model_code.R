# ---- driver ----
set.seed(42)
d <- make_data()

# Block 2: Simple linear regression with one predictor
res_2 <- analyze_block_2(d)

# ... (rest of the blocks remain unchanged)

# Block 25: Standardize x1 to have unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
res_25 <- list(sdz = sdz, mnz = mnz)

# Block 48: Average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 48]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_48 <- list(mu = mu, sdv = sdv, rng = rng)

# Block 50: Standardize x1 to have unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
sdz <- sd(z)
mnz <- mean(z)
res_50 <- list(sdz = sdz, mnz = mnz)

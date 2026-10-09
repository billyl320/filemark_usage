# Analyze block 60: count observations with x1 > 1
res_60 <- analyze_block_60(d)

# Analyze block 57: compute mean of x3 with na.rm = TRUE
res_57 <- analyze_block_57(d)

# Analyze block 64: standardize x1 by dividing by sd(x1)
res_64 <- analyze_block_64(d)

# Analyze block 65: count observations with x1 > 1
res_65 <- analyze_block_65(d)

# Analyze block 92: compute mean of x3 with na.rm = TRUE
res_92 <- analyze_block_92(d)
analyze_block_60 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_57 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_64 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_65 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_92 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

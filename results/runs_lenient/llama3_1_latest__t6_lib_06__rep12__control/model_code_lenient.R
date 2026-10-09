# Analyze block 60
res_60 <- analyze_block_60(d)

# Analyze block 65
res_65 <- analyze_block_65(d)

# Analyze block 59
res_59 <- analyze_block_59(d)

# Analyze block 61
res_61 <- analyze_block_61(d)

# Analyze block 62
res_62 <- analyze_block_62(d)

# Analyze block 64
res_64 <- analyze_block_64(d)
# Block 60: Count observations with x1 > 1 (not > 0).
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# Block 65: Compute the mean of x3 with na.rm = TRUE so it is not NA.
analyze_block_65 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# Block 59: Standardize x1 by dividing by sd(x1) (so sdz == 1).
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# Block 61: Count observations with x1 > 1 (not > 0).
analyze_block_61 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# Block 62: Compute the mean of x3 with na.rm = TRUE so it is not NA.
analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# Block 64: Standardize x1 by dividing by sd(x1) (so sdz == 1).
analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

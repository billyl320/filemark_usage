# ---- blocks with requested changes ----
# Block 48: Fix to use na.rm = TRUE
analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# Block 50: Fix to divide by sd(x1) instead of var(x1)
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# The rest of the blocks remain unchanged as they already meet the requirements

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients[, 4]
  list(res = res)
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_15 <- analyze_block_15(d)

# Other blocks remain the same...

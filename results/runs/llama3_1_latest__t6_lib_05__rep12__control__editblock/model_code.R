# ---- block 57 ----
analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  resid <- residuals(m)
  r_sqr <- summary(m)$r.squared
  n_obs <- nrow(d)
  return(list(resid = resid, r_sqr = r_sqr, n_obs = n_obs))
}

# ---- block 58 ----
analyze_block_58 <- function(d) {
  x1_mean <- mean(d$x1, na.rm = TRUE)
  sd_x1 <- sd(d$x1, na.rm = TRUE)
  return(list(x1_mean = x1_mean, sd_x1 = sd_x1))
}

# ---- block 61 ----
analyze_block_61 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

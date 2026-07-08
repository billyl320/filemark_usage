# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

# ---- analyze_block_63 ----
analyze_block_63 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

# ---- analyze_block_66 ----
analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_69 ----
analyze_block_69 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_72 ----
analyze_block_72 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

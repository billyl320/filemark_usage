# ---- driver ----
set.seed(42)
d <- make_data()
res_57 <- analyze_block_57(d)  # Standardize x1 by dividing by sd(x1)
res_58 <- analyze_block_58(d)  # Compute mean of x3 with na.rm = TRUE
res_59 <- analyze_block_59(d)  # Include x2 in the linear model (y ~ x1 + x2)
res_60 <- analyze_block_60(d)  # Include x2 in the linear model (y ~ x1 + x2)
res_61 <- analyze_block_61(d)  # Compute mean of x3 with na.rm = TRUE

# The following blocks will be modified:

analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = 1, mnz = mean(z))
}

analyze_block_58 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

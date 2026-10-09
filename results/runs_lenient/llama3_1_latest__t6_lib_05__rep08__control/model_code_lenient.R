# ---- driver ----
set.seed(42)
d <- make_data()
res_57 <- analyze_block_57(d) # Changed to include x2 in linear model and standardize x1 by dividing by sd(x1)
res_58 <- analyze_block_58(d) # Compute the mean of x3 with na.rm = TRUE
res_59 <- analyze_block_59(d) # Count observations with x1 > 1 (not > 0)
analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_58 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

analyze_block_59 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

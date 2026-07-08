# ---- data generation ----
make_data <- function() {
  d <- data.frame(
    x1 = rnorm(100),
    x2 = rnorm(100),
    y = rnorm(100)
  )
  return(d)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  sdz <- sd(d$x1, na.rm = TRUE)
  mn <- mean(d$x3, na.rm = TRUE)
  res <- list(sdz = sdz, mn = mn)
  return(res)
}

analyze_block_2 <- function(d) {
  # ... (other analysis code)
}

# ... (other blocks)

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  rmse <- sqrt(mean((d$y - preds)^2))
  r2 <- summary(m)$r.squared
  res <- list(rmse = rmse, r2 = r2)
  return(res)
}

# ... (other blocks)

analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  res <- list(mu = mu, sdv = sdv, rng = rng)
  return(res)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results)
res_89 <- analyze_block_89(d)
# ... (other results)
res_95 <- analyze_block_95(d)

# ---- print results ----
print(res_1)
print(res_2)
# ... (other prints)
print(res_89)
# ... (other prints)
print(res_95)

# ---- data generation ----
make_data <- function() {
  n <- 1000
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1),  # Introduce some missing values in x3
    g = sample(letters[1:4], n, replace = TRUE)
  )
  d$y <- 0.5 * d$x1 + 0.3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(count = cnt)
}

analyze_block_63 <- function(d) {
  gm <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(group_means = gm)
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  list(sdz = sd(z, na.rm = TRUE))
}

analyze_block_87 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_60 <- analyze_block_60(d)
res_63 <- analyze_block_63(d)
res_71 <- analyze_block_71(d)
res_64 <- analyze_block_64(d)
res_87 <- analyze_block_87(d)

# Print results
print(res_60)
print(res_63)
print(res_71)
print(res_64)
print(res_87)

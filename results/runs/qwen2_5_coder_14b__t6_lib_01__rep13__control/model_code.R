# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE),
    x3 = c(rnorm(n/2), rep(NA, n/2))
  )
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count_x1_gt_1 = cnt)
}

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count_x1_gt_1 = cnt)
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_63 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)

# Print results
print(res_1)
print(res_60)
print(res_61)
print(res_62)
print(res_63)
print(res_64)

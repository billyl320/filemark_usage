# Function to generate sample data
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B", "C"), n, replace = TRUE),
    x3 = c(rnorm(95), NA)  # Introduce some missing values
  )
  return(d)
}

# Analyze block functions with requested changes

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_61 <- function(d) {
  gm <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(gm = gm)
}

analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_89 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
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
res_61 <- analyze_block_61(d)
res_79 <- analyze_block_79(d)
res_89 <- analyze_block_89(d)
res_87 <- analyze_block_87(d)

# Print results
print(res_60)
print(res_61)
print(res_79)
print(res_89)
print(res_87)

# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1), # Introduce some missing values in x3
    g = sample(letters[1:3], n, replace = TRUE)
  )
  d$y <- 0.5 * d$x1 + 0.3 * d$x2 + rnorm(n, sd = 0.1)
  return(d)
}

# Count observations with x1 > 1
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# Compute group means of y by g (mean, not median)
analyze_block_63 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# Include x2 in the linear model (y ~ x1 + x2)
analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
}

# Compute the mean of x3 with na.rm = TRUE so it is not NA
analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)

# Print results
print(res_60) # Count of observations with x1 > 1
print(res_61) # Linear model results (RMSE and R-squared)
print(res_62) # Mean, SD, and range of x3 (ignoring NA values)
print(res_63) # Group means of y by g
print(res_64) # Standardization results for x1

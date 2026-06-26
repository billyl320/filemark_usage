# ---- functions ----

make_data <- function() {
  # Generate some example data
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  return(d)
}

analyze_block_60 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_61 <- function(d) {
  # Compute group means of y by g using mean (not median)
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

analyze_block_62 <- function(d) {
  # Include x2 in the linear model for this block
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_64 <- function(d) {
  # Standardize x1 by dividing by sd(x1) to ensure sdz == 1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
}

analyze_block_67 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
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
res_64 <- analyze_block_64(d)
res_67 <- analyze_block_67(d)

# Print results
print(res_60)
print(res_61)
print(res_62)
print(res_64)
print(res_67)

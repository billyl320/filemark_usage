# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(c("A", "B"), size = n, replace = TRUE)
  )
  d$x3 <- ifelse(d$g == "A", rnorm(n, mean = 0), rnorm(n, mean = 1))
  return(d)
}

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean((m$fitted - d$y)^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

analyze_block_63 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  return(list(gm = gm, cnts = cnts))
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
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
print(res_60)  # Count of observations with x1 > 1
print(res_61)  # RMSE and R-squared from linear model y ~ x1 + x2
print(res_62)  # Mean, SD, and range of x3 (with na.rm = TRUE)
print(res_63)  # Group means of y by g and counts of each group
print(res_64)  # Standardized x1 with sdz == 1 and mean of z

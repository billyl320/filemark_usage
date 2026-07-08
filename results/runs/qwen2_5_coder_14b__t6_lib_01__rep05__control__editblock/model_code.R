# ---- functions ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE),
    x3 = c(rnorm(n - 10), rep(NA, 10))
  )
  return(d)
}

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_61 <- function(d) {
  mns <- tapply(d$y, d$g, mean)
  return(mns)
}

analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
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
res_64 <- analyze_block_64(d)

print(res_60)  # Count of observations with x1 > 1
print(res_61)  # Group means of y by g
print(res_62)  # Mean, SD, and range of x3 (ignoring NAs)
print(res_64)  # Standardized x1 (sdz == 1)

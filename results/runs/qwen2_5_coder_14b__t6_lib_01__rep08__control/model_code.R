# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE),
    x3 = c(rnorm(50), rep(NA, 50))
  )
  return(d)
}

analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_2 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(coef(m))
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results
print(res_1)  # Count of observations with x1 > 1
print(res_2)  # Group means of y by g
print(res_3)  # Coefficients of the linear model y ~ x1 + x2
print(res_4)  # Standardization of x1 (sdz == 1)
print(res_5)  # Mean, SD, and range of x3 with na.rm = TRUE

# ---- functions ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA),  # Introduce some missing values in x3
    g = sample(letters[1:4], n, replace = TRUE)
  )
  d$y <- 0.5 * d$x1 + 0.3 * d$x2 + rnorm(n)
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
  return(coef(m))
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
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
print(res_3)  # Coefficients from the linear model (y ~ x1 + x2)
print(res_4)  # Standardized x1 values
print(res_5)  # Mean of x3 with na.rm = TRUE

# Note: The other blocks are not included in this example as they were not part of the requested changes.

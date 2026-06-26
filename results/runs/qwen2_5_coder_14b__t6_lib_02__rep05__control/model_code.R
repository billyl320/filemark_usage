# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], size = n, replace = TRUE)
  )
  # Introduce missing values in x3
  d$x3 <- rnorm(n)
  d$x3[sample(1:n, size = floor(0.2 * n))] <- NA
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(list(coefficients = coef(m), summary = summary(m)))
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_4 <- function(d) {
  means <- tapply(d$y, d$g, mean)
  return(means)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# Additional blocks (if needed) can be added here following the same pattern

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)

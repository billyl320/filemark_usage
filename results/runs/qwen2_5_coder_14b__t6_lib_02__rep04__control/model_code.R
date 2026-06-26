# ---- function definitions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

analyze_block_1 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  sum(d$x1 > 1)
}

analyze_block_7 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  sum(d$x1 > 1)
}

analyze_block_10 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_13 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  mean(d$x3, na.rm = TRUE)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_4 <- analyze_block_4(d)
res_7 <- analyze_block_7(d)
res_10 <- analyze_block_10(d)
res_13 <- analyze_block_13(d)

# Print results
print(res_1)
print(res_4)
print(res_7)
print(res_10)
print(res_13)

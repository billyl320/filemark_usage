# ---- functions ----

make_data <- function() {
  n <- 500
  g <- sample(letters[1:3], size = n, replace = TRUE)
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- rpois(n, lambda = 3)
  e <- rnorm(n, mean = 0, sd = 5)
  y <- 2 + 0.5 * x1 - 0.3 * x2 + e
  data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

analyze_block_1 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_2 <- function(d) {
  # Compute group means of y by g (mean)
  tapply(d$y, d$g, mean)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_4 <- function(d) {
  # Compute group means of y by g (mean)
  tapply(d$y, d$g, mean)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)  # Count of observations with x1 > 1
print(res_2)  # Group means of y by g (mean)
print(res_3)  # Count of observations with x1 > 1
print(res_4)  # Group means of y by g (mean)

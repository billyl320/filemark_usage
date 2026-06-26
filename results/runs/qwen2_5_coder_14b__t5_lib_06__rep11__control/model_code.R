# ---- data generation ----
make_data <- function() {
  n <- 1000
  g <- sample(letters[1:5], size = n, replace = TRUE)
  x1 <- rnorm(n, mean = 0, sd = 1)
  x2 <- rnorm(n, mean = 0, sd = 1)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
}

analyze_block_2 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_3 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  mx3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mx3)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)

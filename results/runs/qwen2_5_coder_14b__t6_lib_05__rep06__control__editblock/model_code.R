# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:4], n, replace = TRUE)
  x3 <- rnorm(n, mean = 20, sd = 8)
  x3[sample(1:n, size = floor(0.2 * n))] <- NA
  data.frame(x1 = x1, x2 = x2, y = y, g = g, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z_x1 <- scale(d$x1)
  list(sdz = sd(z_x1))
}

analyze_block_3 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z_x1 <- scale(d$x1)
  list(sdz = sd(z_x1))
}

analyze_block_4 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_5 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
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
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)

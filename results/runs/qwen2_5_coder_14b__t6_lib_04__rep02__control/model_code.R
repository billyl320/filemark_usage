# ---- data generation ----
make_data <- function() {
  n <- 100
  g <- sample(letters[1:3], size = n, replace = TRUE)
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 50, sd = 10)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y_by_g = gm_y_by_g)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_3 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt_x1_gt_1)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)

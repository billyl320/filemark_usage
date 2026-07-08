# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  x3 <- rpois(n, lambda = 5) + rnorm(n, sd = 1)
  y <- 2 * x1 + 3 * x2 - 4 * x3 + rnorm(n, sd = 5)
  
  # Introduce some NA values in x3
  x3[sample(1:n, size = n/10)] <- NA
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_2 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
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

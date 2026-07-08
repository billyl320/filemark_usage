# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  x3 <- rpois(n, lambda = 5)
  y <- 2 * x1 + 3 * x2 + 4 * x3 + rnorm(n, mean = 0, sd = 10)
  
  return(data.frame(x1 = x1, x2 = x2, x3 = x3, y = y))
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(mu_x3)
}

analyze_block_2 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(mu_x3)
}

analyze_block_38 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  return(cnt_x1_gt_1)
}

analyze_block_54 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  return(cnt_x1_gt_1)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_38 <- analyze_block_38(d)
res_54 <- analyze_block_54(d)

# Print results for verification
print(paste("Mean of x3 (Block 1):", res_1))
print(paste("Mean of x3 (Block 2):", res_2))
print(paste("Count of x1 > 1 (Block 38):", res_38))
print(paste("Count of x1 > 1 (Block 54):", res_54))

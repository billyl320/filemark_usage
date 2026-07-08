# ---- data generation ----
make_data <- function(n = 100) {
  d <- data.frame(
    y = rnorm(n, mean = 50, sd = 10),
    x1 = rnorm(n, mean = 20, sd = 5),
    x2 = rnorm(n, mean = 30, sd = 7),
    g = sample(letters[1:4], n, replace = TRUE)
  )
  d$x3 <- ifelse(runif(n) > 0.9, NA, rnorm(n, mean = 40, sd = 8))
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Block 1: Compute the mean of y
  list(mean_y = mean(d$y))
}

analyze_block_2 <- function(d) {
  # Block 2: Compute the standard deviation of x1
  list(sd_x1 = sd(d$x1))
}

# ... (other analyze_block functions remain unchanged)

analyze_block_60 <- function(d) {
  # Block 60: Fit a linear model with y ~ x1 + x2 and compute RMSE
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean((d$y - predict(m))^2))
  list(rmse = rmse)
}

analyze_block_43 <- function(d) {
  # Block 43: Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_79 <- function(d) {
  # Block 79: Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_48 <- function(d) {
  # Block 48: Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_84 <- function(d) {
  # Block 84: Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_52 <- function(d) {
  # Block 52: Compute group means of y by g using mean()
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_61 <- function(d) {
  # Block 61: Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

# ... (other analyze_block functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain unchanged)
res_60 <- analyze_block_60(d)
res_43 <- analyze_block_43(d)
res_79 <- analyze_block_79(d)
res_48 <- analyze_block_48(d)
res_84 <- analyze_block_84(d)
res_52 <- analyze_block_52(d)
res_61 <- analyze_block_61(d)
# ... (other res assignments remain unchanged)

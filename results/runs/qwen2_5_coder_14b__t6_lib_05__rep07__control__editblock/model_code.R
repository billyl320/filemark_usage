# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1)
  )
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Compute the mean of x1
  mean_x1 <- mean(d$x1)
  return(mean_x1)
}

analyze_block_2 <- function(d) {
  # Compute the standard deviation of x2
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

analyze_block_3 <- function(d) {
  # Compute the correlation between x1 and x2
  cor_x1_x2 <- cor(d$x1, d$x2)
  return(cor_x1_x2)
}

analyze_block_4 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(mean_x3)
}

analyze_block_5 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1)
  return(count_x1_gt_1)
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
print(res_1)  # Mean of x1
print(res_2)  # Standard deviation of x2
print(res_3)  # Correlation between x1 and x2
print(res_4)  # Mean of x3 with na.rm = TRUE
print(res_5)  # Count of observations with x1 > 1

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
  # Compute the standard deviation of x1
  sd_x1 <- sd(d$x1)
  return(sd_x1)
}

analyze_block_3 <- function(d) {
  # Compute the median of x1
  median_x1 <- median(d$x1)
  return(median_x1)
}

analyze_block_4 <- function(d) {
  # Compute the range of x1
  range_x1 <- max(d$x1) - min(d$x1)
  return(range_x1)
}

analyze_block_5 <- function(d) {
  # Compute the mean of x2
  mean_x2 <- mean(d$x2)
  return(mean_x2)
}

analyze_block_6 <- function(d) {
  # Compute the standard deviation of x2
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

analyze_block_7 <- function(d) {
  # Compute the median of x2
  median_x2 <- median(d$x2)
  return(median_x2)
}

analyze_block_8 <- function(d) {
  # Compute the range of x2
  range_x2 <- max(d$x2) - min(d$x2)
  return(range_x2)
}

analyze_block_9 <- function(d) {
  # Compute the mean of x3, ignoring NA values
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(mean_x3)
}

analyze_block_10 <- function(d) {
  # Compute the standard deviation of x3, ignoring NA values
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

analyze_block_11 <- function(d) {
  # Compute the median of x3, ignoring NA values
  median_x3 <- median(d$x3, na.rm = TRUE)
  return(median_x3)
}

analyze_block_12 <- function(d) {
  # Compute the range of x3, ignoring NA values
  range_x3 <- max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE)
  return(range_x3)
}

analyze_block_13 <- function(d) {
  # Standardize x1 by dividing by its standard deviation
  z_x1 <- d$x1 / sd(d$x1)
  return(z_x1)
}

analyze_block_14 <- function(d) {
  # Standardize x2 by dividing by its standard deviation
  z_x2 <- d$x2 / sd(d$x2)
  return(z_x2)
}

analyze_block_15 <- function(d) {
  # Fit a linear model with y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)

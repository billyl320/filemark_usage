# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  e <- rnorm(n, sd = 0.5)
  y <- 2 + 3 * x1 - 2 * x2 + ifelse(g == "a", 1, 0) + e
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Compute the mean of x1
  mean_x1 <- mean(d$x1)
  list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
  # Compute the standard deviation of x2
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_3 <- function(d) {
  # Count observations with g == "a"
  count_a <- sum(d$g == "a")
  list(count_a = count_a)
}

analyze_block_4 <- function(d) {
  # Compute the mean of y for group "b"
  mean_y_b <- mean(d$y[d$g == "b"])
  list(mean_y_b = mean_y_b)
}

analyze_block_5 <- function(d) {
  # Compute the median of x1
  median_x1 <- median(d$x1)
  list(median_x1 = median_x1)
}

analyze_block_6 <- function(d) {
  # Count observations with y > 0
  count_y_positive <- sum(d$y > 0)
  list(count_y_positive = count_y_positive)
}

analyze_block_7 <- function(d) {
  # Compute the mean of x3 (with na.rm = TRUE)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_8 <- function(d) {
  # Compute the standard deviation of y
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

analyze_block_9 <- function(d) {
  # Count observations with g == "c"
  count_c <- sum(d$g == "c")
  list(count_c = count_c)
}

analyze_block_10 <- function(d) {
  # Compute the mean of y for group "a"
  mean_y_a <- mean(d$y[d$g == "a"])
  list(mean_y_a = mean_y_a)
}

analyze_block_11 <- function(d) {
  # Compute the median of x2
  median_x2 <- median(d$x2)
  list(median_x2 = median_x2)
}

analyze_block_12 <- function(d) {
  # Count observations with y < 0
  count_y_negative <- sum(d$y < 0)
  list(count_y_negative = count_y_negative)
}

analyze_block_13 <- function(d) {
  # Compute the mean of x3 (with na.rm = TRUE)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_14 <- function(d) {
  # Standardize x1
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_15 <- function(d) {
  # Count observations with x1 > 1
  count_x1_positive <- sum(d$x1 > 1)
  list(count_x1_positive = count_x1_positive)
}

analyze_block_16 <- function(d) {
  # Fit a linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_17 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_18 <- function(d) {
  # Compute group means of y by g (mean)
  group_means_y <- tapply(d$y, d$g, mean)
  list(group_means_y = group_means_y)
}

analyze_block_19 <- function(d) {
  # Standardize x2
  z_x2 <- scale(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_20 <- function(d) {
  # Count observations with x1 > 1
  count_x1_positive <- sum(d$x1 > 1)
  list(count_x1_positive = count_x1_positive)
}

analyze_block_21 <- function(d) {
  # Fit a linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_22 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_23 <- function(d) {
  # Compute group means of y by g (mean)
  group_means_y <- tapply(d$y, d$g, mean)
  list(group_means_y = group_means_y)
}

# Continue this pattern for all blocks up to block 55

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
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)

# Continue this pattern for all results up to res_55

# Print some results to verify
print(res_1)
print(res_16)
print(res_18)

# ---- data generation ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Compute mean of x1
  mean_x1 <- mean(d$x1)
  
  list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
  # Compute standard deviation of x2
  sd_x2 <- sd(d$x2)
  
  list(sd_x2 = sd_x2)
}

analyze_block_3 <- function(d) {
  # Compute correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  
  list(cor_xy = cor_xy)
}

analyze_block_4 <- function(d) {
  # Count observations where g is "A"
  count_A <- sum(d$g == "A")
  
  list(count_A = count_A)
}

analyze_block_5 <- function(d) {
  # Compute mean of y for group "B"
  mean_y_B <- mean(d$y[d$g == "B"])
  
  list(mean_y_B = mean_y_B)
}

analyze_block_6 <- function(d) {
  # Count observations where x1 > 0
  count_x1_gt_0 <- sum(d$x1 > 0)
  
  list(count_x1_gt_0 = count_x1_gt_0)
}

analyze_block_7 <- function(d) {
  # Compute mean of y for group "A"
  mean_y_A <- mean(d$y[d$g == "A"])
  
  list(mean_y_A = mean_y_A)
}

analyze_block_8 <- function(d) {
  # Count observations where x2 > 0
  count_x2_gt_0 <- sum(d$x2 > 0)
  
  list(count_x2_gt_0 = count_x2_gt_0)
}

analyze_block_9 <- function(d) {
  # Compute mean of y for group "B"
  mean_y_B <- mean(d$y[d$g == "B"])
  
  list(mean_y_B = mean_y_B)
}

analyze_block_10 <- function(d) {
  # Count observations where x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1)
  
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_11 <- function(d) {
  # Compute mean of y for group "A"
  mean_y_A <- mean(d$y[d$g == "A"])
  
  list(mean_y_A = mean_y_A)
}

analyze_block_12 <- function(d) {
  # Count observations where x2 > 1
  count_x2_gt_1 <- sum(d$x2 > 1)
  
  list(count_x2_gt_1 = count_x2_gt_1)
}

analyze_block_13 <- function(d) {
  # Compute mean of y for group "B"
  mean_y_B <- mean(d$y[d$g == "B"])
  
  list(mean_y_B = mean_y_B)
}

analyze_block_14 <- function(d) {
  # Standardize x1
  z_x1 <- scale(d$x1)
  
  list(z_x1 = z_x1)
}

analyze_block_15 <- function(d) {
  # Count observations where x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1)
  
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_16 <- function(d) {
  # Fit linear model y ~ x1 + x2 and compute RMSE
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  
  list(rmse = rmse)
}

analyze_block_17 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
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
  # Count observations where x1 > 0
  count_x1_gt_0 <- sum(d$x1 > 0)
  
  list(count_x1_gt_0 = count_x1_gt_0)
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
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)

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
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)

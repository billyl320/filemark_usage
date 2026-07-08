# ---- data generation ----

make_data <- function(n = 100) {
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:4], n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1, x2, g, y)
}

# ---- analysis blocks ----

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
  # Compute the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_4 <- function(d) {
  # Count observations with g == "a"
  count_a <- sum(d$g == "a")
  list(count_a = count_a)
}

analyze_block_5 <- function(d) {
  # Compute the mean of y for group "b"
  mean_y_b <- mean(d$y[d$g == "b"], na.rm = TRUE)
  list(mean_y_b = mean_y_b)
}

analyze_block_6 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_7 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_8 <- function(d) {
  # Compute the median of y for group "c"
  median_y_c <- median(d$y[d$g == "c"], na.rm = TRUE)
  list(median_y_c = median_y_c)
}

analyze_block_9 <- function(d) {
  # Count observations with g == "d"
  count_d <- sum(d$g == "d")
  list(count_d = count_d)
}

analyze_block_10 <- function(d) {
  # Compute the mean of y for group "d"
  mean_y_d <- mean(d$y[d$g == "d"], na.rm = TRUE)
  list(mean_y_d = mean_y_d)
}

analyze_block_11 <- function(d) {
  # Count observations with x2 > 0
  count_x2_gt_0 <- sum(d$x2 > 0, na.rm = TRUE)
  list(count_x2_gt_0 = count_x2_gt_0)
}

analyze_block_12 <- function(d) {
  # Compute the standard deviation of y for group "a"
  sd_y_a <- sd(d$y[d$g == "a"], na.rm = TRUE)
  list(sd_y_a = sd_y_a)
}

analyze_block_13 <- function(d) {
  # Compute the correlation between x2 and y
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x2y = cor_x2y)
}

analyze_block_14 <- function(d) {
  # Standardize x1
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_15 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_16 <- function(d) {
  # Fit a linear model y ~ x1 + x2
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

analyze_block_17 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_18 <- function(d) {
  # Compute group means of y by g
  group_means <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(group_means = group_means)
}

analyze_block_19 <- function(d) {
  # Standardize x2
  z_x2 <- scale(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_20 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_21 <- function(d) {
  # Fit a linear model y ~ x1 + x2
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

analyze_block_22 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_23 <- function(d) {
  # Compute group means of y by g
  group_means <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(group_means = group_means)
}

analyze_block_24 <- function(d) {
  # Standardize x1
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_25 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_26 <- function(d) {
  # Fit a linear model y ~ x1 + x2
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

analyze_block_27 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_28 <- function(d) {
  # Compute group means of y by g
  group_means <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(group_means = group_means)
}

analyze_block_29 <- function(d) {
  # Standardize x2
  z_x2 <- scale(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_30 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_31 <- function(d) {
  # Fit a linear model y ~ x1 + x2
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

analyze_block_32 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_33 <- function(d) {
  # Compute group means of y by g
  group_means <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(group_means = group_means)
}

analyze_block_34 <- function(d) {
  # Standardize x1
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_35 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_36 <- function(d) {
  # Fit a linear model y ~ x1 + x2
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

analyze_block_37 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_38 <- function(d) {
  # Compute group means of y by g
  group_means <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(group_means = group_means)
}

analyze_block_39 <- function(d) {
  # Standardize x2
  z_x2 <- scale(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_40 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(count_x1_gt_1 = count_x1_gt_1)
}

# ---- driver code ----

set.seed(123)

d <- make_data()

res <- lapply(1:40, function(i) {
  res <- tryCatch({
    do.call(paste0("analyze_block_", i), list(d))
  }, error = function(e) e$message)
  list(block = i, result = res)
})

print(res)

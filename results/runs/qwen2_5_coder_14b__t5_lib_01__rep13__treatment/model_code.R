# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  # Calculate the standard deviation of x2
  list(sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  # Calculate the correlation between x1 and y
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  # Group-wise summary of y by g
  list(group_summary_y = tapply(d$y, d$g, mean))
}

analyze_block_5 <- function(d) {
  # Calculate the proportion of x1 > 1
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

analyze_block_6 <- function(d) {
  # Calculate the median of y
  list(median_y = median(d$y))
}

analyze_block_7 <- function(d) {
  # Group-wise summary of x1 by g
  list(group_summary_x1 = tapply(d$x1, d$g, mean))
}

analyze_block_8 <- function(d) {
  # Calculate the range of x2
  list(range_x2 = range(d$x2))
}

analyze_block_9 <- function(d) {
  # Group-wise summary of x2 by g
  list(group_summary_x2 = tapply(d$x2, d$g, mean))
}

analyze_block_10 <- function(d) {
  # Calculate the standard deviation of y
  list(sd_y = sd(d$y))
}

analyze_block_11 <- function(d) {
  # Group-wise summary of y by g (using median)
  list(group_summary_y_median = tapply(d$y, d$g, median))
}

analyze_block_12 <- function(d) {
  # Calculate the mean of x2
  list(mean_x2 = mean(d$x2))
}

analyze_block_13 <- function(d) {
  # Group-wise summary of y by g (using max)
  list(group_summary_y_max = tapply(d$y, d$g, max))
}

analyze_block_14 <- function(d) {
  # Calculate the proportion of x2 > 0
  list(prop_x2_gt_0 = sum(d$x2 > 0) / length(d$x2))
}

analyze_block_15 <- function(d) {
  # Calculate the proportion of x1 > 1 (corrected)
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

analyze_block_16 <- function(d) {
  # Group-wise summary of y by g (using min)
  list(group_summary_y_min = tapply(d$y, d$g, min))
}

analyze_block_17 <- function(d) {
  # Calculate the mean of x3 (not present in data, assuming it's a typo for x1)
  list(mean_x1 = mean(d$x1))
}

analyze_block_18 <- function(d) {
  # Group-wise summary of y by g
  list(group_summary_y = tapply(d$y, d$g, mean))
}

analyze_block_19 <- function(d) {
  # Standardize x1 (mean center and scale to unit variance)
  z_x1 <- scale(d$x1)
  list(z_x1_mean = mean(z_x1), z_x1_sd = sd(z_x1))
}

analyze_block_20 <- function(d) {
  # Calculate the proportion of x1 > 1
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

analyze_block_21 <- function(d) {
  # Fit a linear model y ~ x1 + x2 and return coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_22 <- function(d) {
  # Calculate the mean of x3 (not present in data, assuming it's a typo for x1)
  list(mean_x1 = mean(d$x1))
}

analyze_block_23 <- function(d) {
  # Group-wise summary of y by g (using median, corrected to mean)
  list(group_summary_y = tapply(d$y, d$g, mean))
}

analyze_block_24 <- function(d) {
  # Standardize x1 (mean center and scale to unit variance)
  z_x1 <- scale(d$x1)
  list(z_x1_mean = mean(z_x1), z_x1_sd = sd(z_x1))
}

analyze_block_25 <- function(d) {
  # Calculate the proportion of x1 > 1
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

analyze_block_26 <- function(d) {
  # Fit a linear model y ~ x1 + x2 and return coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_27 <- function(d) {
  # Calculate the mean of x3 (not present in data, assuming it's a typo for x1)
  list(mean_x1 = mean(d$x1))
}

analyze_block_28 <- function(d) {
  # Group-wise summary of y by g
  list(group_summary_y = tapply(d$y, d$g, mean))
}

analyze_block_29 <- function(d) {
  # Standardize x1 (mean center and scale to unit variance)
  z_x1 <- scale(d$x1)
  list(z_x1_mean = mean(z_x1), z_x1_sd = sd(z_x1))
}

analyze_block_30 <- function(d) {
  # Calculate the proportion of x1 > 1
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

analyze_block_31 <- function(d) {
  # Fit a linear model y ~ x1 + x2 and return coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_32 <- function(d) {
  # Calculate the mean of x3 (not present in data, assuming it's a typo for x1)
  list(mean_x1 = mean(d$x1))
}

analyze_block_33 <- function(d) {
  # Group-wise summary of y by g
  list(group_summary_y = tapply(d$y, d$g, mean))
}

analyze_block_34 <- function(d) {
  # Standardize x1 (mean center and scale to unit variance)
  z_x1 <- scale(d$x1)
  list(z_x1_mean = mean(z_x1), z_x1_sd = sd(z_x1))
}

analyze_block_35 <- function(d) {
  # Calculate the proportion of x1 > 1 (corrected)
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

analyze_block_36 <- function(d) {
  # Fit a linear model y ~ x1 + x2 and return coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_37 <- function(d) {
  # Calculate the mean of x3 (not present in data, assuming it's a typo for x1)
  list(mean_x1 = mean(d$x1))
}

analyze_block_38 <- function(d) {
  # Group-wise summary of y by g
  list(group_summary_y = tapply(d$y, d$g, mean))
}

analyze_block_39 <- function(d) {
  # Standardize x1 (mean center and scale to unit variance)
  z_x1 <- scale(d$x1)
  list(z_x1_mean = mean(z_x1), z_x1_sd = sd(z_x1))
}

analyze_block_40 <- function(d) {
  # Calculate the proportion of x1 > 1
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

analyze_block_41 <- function(d) {
  # Fit a linear model y ~ x1 + x2 and return coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_42 <- function(d) {
  # Calculate the mean of x3 (not present in data, assuming it's a typo for x1)
  list(mean_x1 = mean(d$x1))
}

analyze_block_43 <- function(d) {
  # Group-wise summary of y by g
  list(group_summary_y = tapply(d$y, d$g, mean))
}

analyze_block_44 <- function(d) {
  # Standardize x1 (mean center and scale to unit variance)
  z_x1 <- scale(d$x1)
  list(z_x1_mean = mean(z_x1), z_x1_sd = sd(z_x1))
}

analyze_block_45 <- function(d) {
  # Calculate the proportion of x1 > 1
  list(prop_x1_gt_1 = sum(d$x1 > 1) / length(d$x1))
}

# ---- driver code ----

set.seed(123)

d <- make_data()

results <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d)
)

# Print results
lapply(results, print)

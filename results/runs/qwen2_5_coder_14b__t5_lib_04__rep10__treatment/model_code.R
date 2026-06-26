# ---- functions ----

make_data <- function() {
  # Generate some sample data
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:3], n, replace = TRUE)
  
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  mean_x1 <- mean(d$x1)
  list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
  # Calculate the median of x2
  median_x2 <- median(d$x2)
  list(median_x2 = median_x2)
}

analyze_block_3 <- function(d) {
  # Calculate the standard deviation of y
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

analyze_block_4 <- function(d) {
  # Calculate the range of g
  range_g <- range(d$g)
  list(range_g = range_g)
}

analyze_block_5 <- function(d) {
  # Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_6 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_7 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_8 <- function(d) {
  # Calculate the proportion of y values greater than the median
  prop_y_gt_median <- sum(d$y > median(d$y)) / length(d$y)
  list(prop_y_gt_median = prop_y_gt_median)
}

analyze_block_9 <- function(d) {
  # Fit a linear model with x1 predicting y
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_10 <- function(d) {
  # Calculate the variance of x2
  var_x2 <- var(d$x2)
  list(var_x2 = var_x2)
}

analyze_block_11 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_12 <- function(d) {
  # Calculate the interquartile range of y
  iqr_y <- IQR(d$y)
  list(iqr_y = iqr_y)
}

analyze_block_13 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_14 <- function(d) {
  # Calculate the coefficient of variation of x1
  cv_x1 <- sd(d$x1) / mean(d$x1)
  list(cv_x1 = cv_x1)
}

analyze_block_15 <- function(d) {
  # Fit a linear model with x1 predicting y
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_16 <- function(d) {
  # Calculate the skewness of x2
  skew_x2 <- skewness(d$x2)
  list(skew_x2 = skew_x2)
}

analyze_block_17 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_18 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  # Calculate the mean of g
  mean_g <- mean(as.numeric(factor(d$g)))
  list(mean_g = mean_g)
}

analyze_block_20 <- function(d) {
  # Group by g and calculate the mean of y for each group
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

analyze_block_21 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_22 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_23 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_24 <- function(d) {
  # Calculate the standard deviation of g
  sd_g <- sd(as.numeric(factor(d$g)))
  list(sd_g = sd_g)
}

analyze_block_25 <- function(d) {
  # Group by g and calculate the median of y for each group
  median_y_by_g <- tapply(d$y, d$g, median)
  list(median_y_by_g = median_y_by_g)
}

analyze_block_26 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_27 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_28 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_29 <- function(d) {
  # Calculate the range of x2
  range_x2 <- range(d$x2)
  list(range_x2 = range_x2)
}

analyze_block_30 <- function(d) {
  # Group by g and calculate the standard deviation of y for each group
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

analyze_block_31 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_32 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_33 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_34 <- function(d) {
  # Calculate the mean of x2
  mean_x2 <- mean(d$x2)
  list(mean_x2 = mean_x2)
}

analyze_block_35 <- function(d) {
  # Group by g and calculate the range of y for each group
  range_y_by_g <- tapply(d$y, d$g, range)
  list(range_y_by_g = range_y_by_g)
}

analyze_block_36 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_37 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_38 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_39 <- function(d) {
  # Calculate the variance of g
  var_g <- var(as.numeric(factor(d$g)))
  list(var_g = var_g)
}

analyze_block_40 <- function(d) {
  # Group by g and calculate the interquartile range of y for each group
  iqr_y_by_g <- tapply(d$y, d$g, IQR)
  list(iqr_y_by_g = iqr_y_by_g)
}

analyze_block_41 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_42 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_43 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_44 <- function(d) {
  # Calculate the skewness of g
  skew_g <- skewness(as.numeric(factor(d$g)))
  list(skew_g = skew_g)
}

analyze_block_45 <- function(d) {
  # Group by g and calculate the coefficient of variation of y for each group
  cv_y_by_g <- tapply(d$y, d$g, function(x) sd(x) / mean(x))
  list(cv_y_by_g = cv_y_by_g)
}

analyze_block_46 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_47 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_48 <- function(d) {
  # Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_49 <- function(d) {
  # Calculate the kurtosis of g
  kurt_g <- kurtosis(as.numeric(factor(d$g)))
  list(kurt_g = kurt_g)
}

analyze_block_50 <- function(d) {
  # Group by g and calculate the skewness of y for each group
  skew_y_by_g <- tapply(d$y, d$g, skewness)
  list(skew_y_by_g = skew_y_by_g)
}

# ---- driver code ----

set.seed(123)

d <- make_data()

results <- lapply(seq_len(50), function(i) {
  do.call(paste0("analyze_block_", i), list(d))
})

print(results)

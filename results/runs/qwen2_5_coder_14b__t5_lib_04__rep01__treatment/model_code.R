# ---- seed.R ----

make_data <- function() {
  # Generate some sample data
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n, mean = 0.5 * (x1 + x2))
  )
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  mean_x1 <- mean(d$x1)
  return(mean_x1)
}

analyze_block_2 <- function(d) {
  # Calculate the standard deviation of x2
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

analyze_block_3 <- function(d) {
  # Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  return(cor_xy)
}

analyze_block_4 <- function(d) {
  # Fit a linear model with x1 as predictor
  m <- lm(y ~ x1, data = d)
  summary(m)
  return(m)
}

analyze_block_5 <- function(d) {
  # Calculate the variance of y
  var_y <- var(d$y)
  return(var_y)
}

analyze_block_6 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(m)
}

analyze_block_7 <- function(d) {
  # Calculate the median of y
  med_y <- median(d$y)
  return(med_y)
}

analyze_block_8 <- function(d) {
  # Fit a linear model with x2 as predictor
  m <- lm(y ~ x2, data = d)
  summary(m)
  return(m)
}

analyze_block_9 <- function(d) {
  # Calculate the range of x1
  rng_x1 <- max(d$x1) - min(d$x1)
  return(rng_x1)
}

analyze_block_10 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(m)
}

analyze_block_11 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z_x1)
}

analyze_block_12 <- function(d) {
  # Calculate the interquartile range of y
  iqr_y <- IQR(d$y)
  return(iqr_y)
}

analyze_block_13 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(m)
}

analyze_block_14 <- function(d) {
  # Calculate the skewness of x1
  skew_x1 <- mean((d$x1 - mean(d$x1))^3) / (sd(d$x1)^3)
  return(skew_x1)
}

analyze_block_15 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(m)
}

analyze_block_16 <- function(d) {
  # Calculate the kurtosis of y
  kurt_y <- mean((d$y - mean(d$y))^4) / (sd(d$y)^4) - 3
  return(kurt_y)
}

analyze_block_17 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  return(cnt_x1_gt_1)
}

analyze_block_18 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(m)
}

analyze_block_19 <- function(d) {
  # Calculate the mean of y for each group defined by g
  gm_y <- tapply(d$y, d$g, mean)
  return(gm_y)
}

analyze_block_20 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(m)
}

# Additional functions for blocks 21 to 55 would follow the same pattern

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
# Continue for res_21 to res_55 following the same pattern

# ---- end of seed.R ----

# ---- seed.R ----

set.seed(42)

make_data <- function() {
  n <- 500
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 + 2 * x1 - 1.5 * x2 + rnorm(n, sd = 2)
  
  data.frame(x1 = x1, x2 = x2, y = y)
}

# ---- analysis.R ----

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  mean_x1 <- mean(d$x1)
  list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
  # Calculate the standard deviation of x2
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_3 <- function(d) {
  # Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_4 <- function(d) {
  # Fit a linear model with x1 as predictor
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_5 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_6 <- function(d) {
  # Calculate the residuals from the linear model
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_7 <- function(d) {
  # Plot y vs. x1
  plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_8 <- function(d) {
  # Plot y vs. x2
  plot(d$x2, d$y, main = "Plot of y vs x2", xlab = "x2", ylab = "y")
}

analyze_block_9 <- function(d) {
  # Calculate the coefficient of determination (R-squared)
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_10 <- function(d) {
  # Calculate the adjusted R-squared
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_11 <- function(d) {
  # Standardize x1
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_12 <- function(d) {
  # Calculate the variance of y
  var_y <- var(d$y)
  list(var_y = var_y)
}

analyze_block_13 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_14 <- function(d) {
  # Calculate the coefficients of the linear model
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_15 <- function(d) {
  # Calculate the intercept of the linear model
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)[1]
}

analyze_block_16 <- function(d) {
  # Calculate the slope for x1 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)["x1"]
}

analyze_block_17 <- function(d) {
  # Count observations where x1 > 1
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_18 <- function(d) {
  # Fit a linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  # Calculate the mean of x3 (if it exists)
  if ("x3" %in% colnames(d)) {
    mean_x3 <- mean(d$x3)
    list(mean_x3 = mean_x3)
  } else {
    list(mean_x3 = NA)
  }
}

analyze_block_20 <- function(d) {
  # Group-wise summary of y by x1
  tapply(d$y, d$x1, summary)
}

# ---- driver.R ----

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

# Print results for verification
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

# ---- feedback.R ----

# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_04/seed.R`
Exported: deterministic (generated)

## Comment 1 (line 104)

**Selected text:**

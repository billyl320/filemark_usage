# ---- library ----
library(dplyr)
library(tidyr)

# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:4], n, replace = TRUE)
  
  data.frame(x1, x2, y, g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Summary statistics for x1
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # Summary statistics for x2
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  # Summary statistics for y
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  # Correlation between x1 and x2
  cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
  # Correlation between x1 and y
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  # Correlation between x2 and y
  cor(d$x2, d$y)
}

analyze_block_7 <- function(d) {
  # Linear model with both predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_8 <- function(d) {
  # Predicted values from the linear model
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = d)
}

analyze_block_9 <- function(d) {
  # Residuals from the linear model
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_10 <- function(d) {
  # Standardized residuals from the linear model
  m <- lm(y ~ x1 + x2, data = d)
  rstandard(m)
}

analyze_block_11 <- function(d) {
  # Standardizing x1 to have unit SD
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_12 <- function(d) {
  # Standardizing x2 to have unit SD
  z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_13 <- function(d) {
  # Linear model with both predictors using standardized variables
  m <- lm(y ~ z_x1 + z_x2, data = d)
  summary(m)$coefficients
}

analyze_block_14 <- function(d) {
  # Predicted values from the linear model with standardized variables
  m <- lm(y ~ z_x1 + z_x2, data = d)
  predict(m, newdata = d)
}

analyze_block_15 <- function(d) {
  # Residuals from the linear model with standardized variables
  m <- lm(y ~ z_x1 + z_x2, data = d)
  residuals(m)
}

analyze_block_16 <- function(d) {
  # Standardized residuals from the linear model with standardized variables
  m <- lm(y ~ z_x1 + z_x2, data = d)
  rstandard(m)
}

analyze_block_17 <- function(d) {
  # Count of x1 > 1
  cnt <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_18 <- function(d) {
  # Linear model with both predictors and interaction term
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$coefficients
}

analyze_block_19 <- function(d) {
  # Group-wise mean of y
  d %>% group_by(g) %>% summarise(mean_y = mean(y))
}

analyze_block_20 <- function(d) {
  # Group-wise standard deviation of y
  d %>% group_by(g) %>% summarise(sd_y = sd(y))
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

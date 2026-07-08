# ---- data generation ----

make_data <- function(n = 500) {
  set.seed(42)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 + 2 * x1 - 1.5 * x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  x3 <- rnorm(n) * (g == "A") + rnorm(n, mean = 2) * (g == "B") + rnorm(n, mean = -2) * (g == "C")
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  # Compute the mean of y
  mean_y <- mean(d$y)
  list(mean_y = mean_y)
}

analyze_block_2 <- function(d) {
  # Compute the standard deviation of x1
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_3 <- function(d) {
  # Compute the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_4 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_5 <- function(d) {
  # Compute the mean of g
  mean_g <- table(d$g) / nrow(d)
  list(mean_g = mean_g)
}

analyze_block_6 <- function(d) {
  # Compute the median of x3
  median_x3 <- median(d$x3, na.rm = TRUE)
  list(median_x3 = median_x3)
}

analyze_block_7 <- function(d) {
  # Compute the range of y
  range_y <- range(d$y)
  list(range_y = range_y)
}

analyze_block_8 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors and g as a factor
  m <- lm(y ~ x1 + x2 + g, data = d)
  summary(m)
}

analyze_block_9 <- function(d) {
  # Compute the standard deviation of x3
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(sd_x3 = sd_x3)
}

analyze_block_10 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors and g as an interaction term
  m <- lm(y ~ x1 * x2 + g, data = d)
  summary(m)
}

analyze_block_11 <- function(d) {
  # Compute the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

analyze_block_12 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors and g as a factor
  m <- lm(y ~ x1 + x2 + g, data = d)
  summary(m)
}

analyze_block_13 <- function(d) {
  # Compute the standard deviation of y
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

analyze_block_14 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_15 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_16 <- function(d) {
  # Compute the proportion of observations where x1 > 0
  prop_x1_pos <- sum(d$x1 > 0) / nrow(d)
  list(prop_x1_pos = prop_x1_pos)
}

analyze_block_17 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_18 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_19 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_20 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# Additional blocks can be added similarly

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

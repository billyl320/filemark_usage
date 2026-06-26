# ---- helper functions ----

make_data <- function() {
  n <- 500
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- rnorm(n, mean = 5, sd = 1.5)
  y <- 3 + 2 * x1 + 1.5 * x2 + rnorm(n, sd = 2)
  
  # Introduce missing values in x3
  x3 <- rnorm(n, mean = 8, sd = 3)
  x3[sample(1:n, size = n/10)] <- NA
  
  data.frame(x1 = x1, x2 = x2, y = y, x3 = x3, g = sample(c("A", "B"), n, replace = TRUE))
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Summary statistics for x1
  list(mean_x1 = mean(d$x1, na.rm = TRUE), sd_x1 = sd(d$x1, na.rm = TRUE))
}

analyze_block_2 <- function(d) {
  # Summary statistics for x2
  list(mean_x2 = mean(d$x2, na.rm = TRUE), sd_x2 = sd(d$x2, na.rm = TRUE))
}

analyze_block_3 <- function(d) {
  # Summary statistics for y
  list(mean_y = mean(d$y, na.rm = TRUE), sd_y = sd(d$y, na.rm = TRUE))
}

analyze_block_4 <- function(d) {
  # Summary statistics for x3
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_5 <- function(d) {
  # Group-wise summary of y by g
  tapply(d$y, d$g, mean)
}

analyze_block_6 <- function(d) {
  # Group-wise summary of x1 by g
  tapply(d$x1, d$g, mean)
}

analyze_block_7 <- function(d) {
  # Group-wise summary of x2 by g
  tapply(d$x2, d$g, mean)
}

analyze_block_8 <- function(d) {
  # Group-wise summary of x3 by g
  tapply(d$x3, d$g, mean)
}

analyze_block_9 <- function(d) {
  # Correlation between y and x1
  cor(d$y, d$x1, use = "complete.obs")
}

analyze_block_10 <- function(d) {
  # Correlation between y and x2
  cor(d$y, d$x2, use = "complete.obs")
}

analyze_block_11 <- function(d) {
  # Correlation between y and x3
  cor(d$y, d$x3, use = "complete.obs")
}

analyze_block_12 <- function(d) {
  # Simple linear model y ~ x1
  summary(lm(y ~ x1, data = d))
}

analyze_block_13 <- function(d) {
  # Simple linear model y ~ x2
  summary(lm(y ~ x2, data = d))
}

analyze_block_14 <- function(d) {
  # Simple linear model y ~ x3
  summary(lm(y ~ x3, data = d))
}

analyze_block_15 <- function(d) {
  # Multiple linear model y ~ x1 + x2
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_16 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  list(mean_zx1 = mean(z_x1), sd_zx1 = sd(z_x1))
}

analyze_block_17 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  # Multiple linear model y ~ x1 + x2
  summary(lm(y ~ x1 + x2, data = d))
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

# ---- data generation ----
make_data <- function() {
  n <- 500
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- runif(n, min = 0, max = 100)
  x3 <- rpois(n, lambda = 5) + rnorm(n, mean = 0, sd = 1)
  x4 <- sample(c("A", "B", "C"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 - 4 * x3 + as.numeric(x4) + rnorm(n, mean = 0, sd = 5)
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3, x4 = x4)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Compute the mean of x1
  list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  # Compute the standard deviation of x2
  list(sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  # Count observations with x4 == "A"
  list(count_A = sum(d$x4 == "A"))
}

analyze_block_4 <- function(d) {
  # Compute the median of y
  list(median_y = median(d$y))
}

analyze_block_5 <- function(d) {
  # Compute the correlation between x1 and y
  list(cor_x1_y = cor(d$x1, d$y))
}

analyze_block_6 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_7 <- function(d) {
  # Count observations with x1 > 0
  list(count_x1_greater_than_0 = sum(d$x1 > 0))
}

analyze_block_8 <- function(d) {
  # Compute the quantile of y at 0.95
  list(quantile_y_095 = quantile(d$y, 0.95))
}

analyze_block_9 <- function(d) {
  # Count observations with x2 > 50
  list(count_x2_greater_than_50 = sum(d$x2 > 50))
}

analyze_block_10 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_11 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count_x1_greater_than_1 = sum(d$x1 > 1))
}

analyze_block_12 <- function(d) {
  # Compute the standard deviation of y
  list(sd_y = sd(d$y))
}

analyze_block_13 <- function(d) {
  # Count observations with x4 == "B"
  list(count_B = sum(d$x4 == "B"))
}

analyze_block_14 <- function(d) {
  # Compute the correlation between x2 and y
  list(cor_x2_y = cor(d$x2, d$y))
}

analyze_block_15 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count_x1_greater_than_1 = sum(d$x1 > 1))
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

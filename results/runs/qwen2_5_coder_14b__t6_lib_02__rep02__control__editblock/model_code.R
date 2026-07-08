# ---- data generation ----
make_data <- function() {
  x1 <- rnorm(100, mean = 10, sd = 2)
  x2 <- rnorm(100, mean = 5, sd = 1.5)
  g <- sample(c("A", "B"), size = 100, replace = TRUE)
  y <- 3 + 0.5 * x1 - 0.3 * x2 + ifelse(g == "A", 2, 0) + rnorm(100, sd = 1)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), var_x1 = var(d$x1))
}

analyze_block_3 <- function(d) {
  list(range_x1 = range(d$x1), IQR_x1 = IQR(d$x1))
}

analyze_block_4 <- function(d) {
  list(mean_g = tapply(d$y, d$g, mean))
}

analyze_block_5 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}

analyze_block_6 <- function(d) {
  list(cor_xy = cor(d$x1, d$y), cov_xy = cov(d$x1, d$y))
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_9 <- function(d) {
  list(range_x3 = range(d$x3, na.rm = TRUE), IQR_x3 = IQR(d$x3, na.rm = TRUE))
}

analyze_block_10 <- function(d) {
  list(mean_g = tapply(d$y, d$g, mean))
}

analyze_block_11 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}

analyze_block_12 <- function(d) {
  list(cor_xy = cor(d$x1, d$y), cov_xy = cov(d$x1, d$y))
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_14 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_15 <- function(d) {
  list(range_x3 = range(d$x3, na.rm = TRUE), IQR_x3 = IQR(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  list(mean_g = tapply(d$y, d$g, mean))
}

analyze_block_17 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}

analyze_block_18 <- function(d) {
  list(cor_xy = cor(d$x1, d$y), cov_xy = cov(d$x1, d$y))
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_20 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

# ... (continue for all blocks up to block 95)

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
# ... (continue for all blocks up to block 95)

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
# ... (continue for all blocks up to block 95)

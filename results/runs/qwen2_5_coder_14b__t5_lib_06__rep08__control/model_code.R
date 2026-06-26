# ---- make_data ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analyze blocks ----
analyze_block_1 <- function(d) {
  # No changes needed for this block
  list(mean_y = mean(d$y), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # No changes needed for this block
  list(mean_x1 = mean(d$x1), median_x2 = median(d$x2))
}

analyze_block_3 <- function(d) {
  # No changes needed for this block
  list(count_g_a = sum(d$g == "a"), count_g_b = sum(d$g == "b"))
}

analyze_block_4 <- function(d) {
  # No changes needed for this block
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_5 <- function(d) {
  # No changes needed for this block
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}

analyze_block_6 <- function(d) {
  # No changes needed for this block
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_7 <- function(d) {
  # No changes needed for this block
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_8 <- function(d) {
  # No changes needed for this block
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_9 <- function(d) {
  # No changes needed for this block
  list(cor_y_x1 = cor(d$y, d$x1))
}

analyze_block_10 <- function(d) {
  # No changes needed for this block
  list(cor_y_x2 = cor(d$y, d$x2))
}

analyze_block_11 <- function(d) {
  # No changes needed for this block
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_12 <- function(d) {
  # No changes needed for this block
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_13 <- function(d) {
  # No changes needed for this block
  list(cor_y_x1 = cor(d$y, d$x1))
}

analyze_block_14 <- function(d) {
  # No changes needed for this block
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_15 <- function(d) {
  # Count observations with x1 > 1
  list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_16 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r_squared = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  # No changes needed for this block
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_18 <- function(d) {
  # Compute group means of y by g using mean
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_19 <- function(d) {
  # No changes needed for this block
  list(count_x1_gt_0 = sum(d$x1 > 0))
}

analyze_block_20 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r_squared = summary(m)$r.squared)
}

# Continue this pattern for all blocks...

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

# Continue this pattern for all results...


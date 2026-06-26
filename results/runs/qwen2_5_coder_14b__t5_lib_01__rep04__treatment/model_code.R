# ---- data generation ----

make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- runif(n, min = 0, max = 1)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + ifelse(g == "A", 5, -5) + rnorm(n, sd = 2)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_x2 = sd(d$x2), var_x2 = var(d$x2))
}

analyze_block_3 <- function(d) {
  list(prop_g_A = sum(d$g == "A") / nrow(d), prop_g_B = sum(d$g == "B") / nrow(d))
}

analyze_block_4 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_5 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_6 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_7 <- function(d) {
  list(quantile_x1_0.25 = quantile(d$x1, 0.25), quantile_x1_0.75 = quantile(d$x1, 0.75))
}

analyze_block_8 <- function(d) {
  list(range_y = max(d$y) - min(d$y))
}

analyze_block_9 <- function(d) {
  list(iqr_x2 = IQR(d$x2))
}

analyze_block_10 <- function(d) {
  list(cv_x1 = sd(d$x1) / mean(d$x1), cv_y = sd(d$y) / mean(d$y))
}

analyze_block_11 <- function(d) {
  list(mean_g_A = mean(d$g == "A"), mean_g_B = mean(d$g == "B"))
}

analyze_block_12 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_y = sum(d$y))
}

analyze_block_13 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_14 <- function(d) {
  list(sd_y_given_g_A = sd(d$y[d$g == "A"]), sd_y_given_g_B = sd(d$y[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 15]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_16 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sigma <- sd(d$x3, na.rm = TRUE)
  range_x3 <- max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE)
  list(mean_x3 = mu, sd_x3 = sigma, range_x3 = range_x3)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  counts <- table(d$g)
  list(group_means_y = gm, group_counts = counts)
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sigma <- sd(d$x3, na.rm = TRUE)
  range_x3 <- max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE)
  list(mean_x3 = mu, sd_x3 = sigma, range_x3 = range_x3)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(group_means_y = gm, group_counts = counts)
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
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)

# Print results for verification
print(res_15$count_x1_greater_than_1)
print(res_18$group_means_y)
print(res_20$count_x1_greater_than_1)
print(res_23$group_means_y)

# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:3], n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  list(count_g_a = sum(d$g == "a"), count_g_b = sum(d$g == "b"))
}

analyze_block_5 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y), cor_x2_y = cor(d$x2, d$y))
}

analyze_block_6 <- function(d) {
  list(min_x1 = min(d$x1), max_x1 = max(d$x1))
}

analyze_block_7 <- function(d) {
  list(min_x2 = min(d$x2), max_x2 = max(d$x2))
}

analyze_block_8 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_9 <- function(d) {
  list(quantile_x1 = quantile(d$x1, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_10 <- function(d) {
  list(quantile_x2 = quantile(d$x2, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_11 <- function(d) {
  list(quantile_y = quantile(d$y, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_12 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_13 <- function(d) {
  list(mean_g_a = mean(d$y[d$g == "a"]), mean_g_b = mean(d$y[d$g == "b"]))
}

analyze_block_14 <- function(d) {
  list(sd_g_a = sd(d$y[d$g == "a"]), sd_g_b = sd(d$y[d$g == "b"]))
}

analyze_block_15 <- function(d) {
  list(count_x1_positive = sum(d$x1 > 0), count_x2_positive = sum(d$x2 > 0))
}

analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_17 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_19 <- function(d) {
  list(count_x1_greater_than_1 = sum(d$x1 > 1), count_x2_greater_than_1 = sum(d$x2 > 1))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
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

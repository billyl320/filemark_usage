# ---- data generation ----
make_data <- function() {
  n <- 1000
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = 50, sd = 10)
  )
  d$y <- with(d, 2 * x1 + 3 * x2 + rnorm(n))
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  res <- list(mu_x1 = mu_x1, sd_x1 = sd_x1)
  return(res)
}

analyze_block_2 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  res <- list(mu_x2 = mu_x2, sd_x2 = sd_x2)
  return(res)
}

analyze_block_3 <- function(d) {
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  res <- list(mu_y = mu_y, sd_y = sd_y)
  return(res)
}

analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  res <- list(cor_xy = cor_xy)
  return(res)
}

analyze_block_5 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  res <- list(cor_x2y = cor_x2y)
  return(res)
}

analyze_block_6 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3, sd_x3 = sd_x3)
  return(res)
}

analyze_block_7 <- function(d) {
  summary_stats <- summary(d$y)
  res <- list(summary_stats = summary_stats)
  return(res)
}

analyze_block_8 <- function(d) {
  summary_stats <- summary(d$x1)
  res <- list(summary_stats = summary_stats)
  return(res)
}

analyze_block_9 <- function(d) {
  summary_stats <- summary(d$x2)
  res <- list(summary_stats = summary_stats)
  return(res)
}

analyze_block_10 <- function(d) {
  summary_stats <- summary(d$x3)
  res <- list(summary_stats = summary_stats)
  return(res)
}

analyze_block_11 <- function(d) {
  sdz_x1 <- d$x1 / sd(d$x1)
  res <- list(sdz_x1 = sdz_x1)
  return(res)
}

analyze_block_12 <- function(d) {
  sdz_x2 <- d$x2 / sd(d$x2)
  res <- list(sdz_x2 = sdz_x2)
  return(res)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary_model <- summary(model)
  res <- list(summary_model = summary_model)
  return(res)
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predictions <- predict(model)
  res <- list(predictions = predictions)
  return(res)
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  residuals <- residuals(model)
  res <- list(residuals = residuals)
  return(res)
}

analyze_block_16 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3, sd_x3 = sd_x3)
  return(res)
}

analyze_block_17 <- function(d) {
  summary_stats <- summary(d$y)
  res <- list(summary_stats = summary_stats)
  return(res)
}

analyze_block_18 <- function(d) {
  summary_stats <- summary(d$x1)
  res <- list(summary_stats = summary_stats)
  return(res)
}

analyze_block_19 <- function(d) {
  summary_stats <- summary(d$x2)
  res <- list(summary_stats = summary_stats)
  return(res)
}

analyze_block_20 <- function(d) {
  summary_stats <- summary(d$x3)
  res <- list(summary_stats = summary_stats)
  return(res)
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

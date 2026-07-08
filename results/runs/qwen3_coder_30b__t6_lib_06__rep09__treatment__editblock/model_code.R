# ---- functions ----
analyze_block_1 <- function(d) {
  res <- list(
    n = nrow(d),
    p = ncol(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    x3_mean = mean(d$x3, na.rm = TRUE),
    x1_sd = sd(d$x1),
    x2_sd = sd(d$x2),
    x3_sd = sd(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_2 <- function(d) {
  res <- list(
    x1_median = median(d$x1),
    x2_median = median(d$x2),
    x3_median = median(d$x3, na.rm = TRUE),
    x1_q1 = quantile(d$x1, 0.25),
    x2_q1 = quantile(d$x2, 0.25),
    x3_q1 = quantile(d$x3, 0.25, na.rm = TRUE)
  )
  return(res)
}

analyze_block_3 <- function(d) {
  res <- list(
    x1_q3 = quantile(d$x1, 0.75),
    x2_q3 = quantile(d$x2, 0.75),
    x3_q3 = quantile(d$x3, 0.75, na.rm = TRUE),
    x1_range = range(d$x1),
    x2_range = range(d$x2),
    x3_range = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_4 <- function(d) {
  res <- list(
    x1_var = var(d$x1),
    x2_var = var(d$x2),
    x3_var = var(d$x3, na.rm = TRUE),
    x1_skew = moments::skewness(d$x1),
    x2_skew = moments::skewness(d$x2),
    x3_skew = moments::skewness(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_5 <- function(d) {
  res <- list(
    x1_kurt = moments::kurtosis(d$x1),
    x2_kurt = moments::kurtosis(d$x2),
    x3_kurt = moments::kurtosis(d$x3, na.rm = TRUE),
    x1_cor = cor(d$x1, d$x2),
    x2_cor = cor(d$x2, d$x3),
    x3_cor = cor(d$x1, d$x3)
  )
  return(res)
}

analyze_block_6 <- function(d) {
  res <- list(
    x1_cov = cov(d$x1, d$x2),
    x2_cov = cov(d$x2, d$x3),
    x3_cov = cov(d$x1, d$x3),
    x1_sum = sum(d$x1),
    x2_sum = sum(d$x2),
    x3_sum = sum(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_7 <- function(d) {
  res <- list(
    x1_prod = prod(d$x1),
    x2_prod = prod(d$x2),
    x3_prod = prod(d$x3, na.rm = TRUE),
    x1_min = min(d$x1),
    x2_min = min(d$x2),
    x3_min = min(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_8 <- function(d) {
  res <- list(
    x1_max = max(d$x1),
    x2_max = max(d$x2),
    x3_max = max(d$x3, na.rm = TRUE),
    x1_any = any(d$x1 > 0),
    x2_any = any(d$x2 > 0),
    x3_any = any(d$x3 > 0, na.rm = TRUE)
  )
  return(res)
}

analyze_block_9 <- function(d) {
  res <- list(
    x1_all = all(d$x1 > 0),
    x2_all = all(d$x2 > 0),
    x3_all = all(d$x3 > 0, na.rm = TRUE),
    x1_unique = length(unique(d$x1)),
    x2_unique = length(unique(d$x2)),
    x3_unique = length(unique(d$x3, na.rm = TRUE))
  )
  return(res)
}

analyze_block_10 <- function(d) {
  res <- list(
    x1_table = table(d$x1),
    x2_table = table(d$x2),
    x3_table = table(d$x3, useNA = "ifany"),
    x1_freq = table(d$x1),
    x2_freq = table(d$x2),
    x3_freq = table(d$x3, useNA = "ifany")
  )
  return(res)
}

analyze_block_11 <- function(d) {
  res <- list(
    x1_sd = sd(d$x1),
    x2_sd = sd(d$x2),
    x3_sd = sd(d$x3, na.rm = TRUE),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    x3_mean = mean(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_12 <- function(d) {
  res <- list(
    x1_median = median(d$x1),
    x2_median = median(d$x2),
    x3_median = median(d$x3, na.rm = TRUE),
    x1_q1 = quantile(d$x1, 0.25),
    x2_q1 = quantile(d$x2, 0.25),
    x3_q1 = quantile(d$x3, 0.25, na.rm = TRUE)
  )
  return(res)
}

analyze_block_13 <- function(d) {
  res <- list(
    x1_q3 = quantile(d$x1, 0.75),
    x2_q3 = quantile(d$x2, 0.75),
    x3_q3 = quantile(d$x3, 0.75, na.rm = TRUE),
    x1_range = range(d$x1),
    x2_range = range(d$x2),
    x3_range = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_14 <- function(d) {
  res <- list(
    x1_var = var(d$x1),
    x2_var = var(d$x2),
    x3_var = var(d$x3, na.rm = TRUE),
    x1_skew = moments::skewness(d$x1),
    x2_skew = moments::skewness(d$x2),
    x3_skew = moments::skewness(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_15 <- function(d) {
  res <- list(
    x1_kurt = moments::kurtosis(d$x1),
    x2_kurt = moments::kurtosis(d$x2),
    x3_kurt = moments::kurtosis(d$x3, na.rm = TRUE),
    x1_cor = cor(d$x1, d$x2),
    x2_cor = cor(d$x2, d$x3),
    x3_cor = cor(d$x1, d$x3)
  )
  return(res)
}

analyze_block_16 <- function(d) {
  res <- list(
    x1_cov = cov(d$x1, d$x2),
    x2_cov = cov(d$x2, d$x3),
    x3_cov = cov(d$x1, d$x3),
    x1_sum = sum(d$x1),
    x2_sum = sum(d$x2),
    x3_sum = sum(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_17 <- function(d) {
  res <- list(
    x1_prod = prod(d$x1),
    x2_prod = prod(d$x2),
    x3_prod = prod(d$x3, na.rm = TRUE),
    x1_min = min(d$x1),
    x2_min = min(d$x2),
    x3_min = min(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_18 <- function(d) {
  res <- list(
    x1_max = max(d$x1),
    x2_max = max(d$x2),
    x3_max = max(d$x3, na.rm = TRUE),
    x1_any = any(d$x1 > 0),
    x2_any = any(d$x2 > 0),
    x3_any = any(d$x3 > 0, na.rm = TRUE)
  )
  return(res)
}

analyze_block_19 <- function(d) {
  res <- list(
    x1_all = all(d$x1 > 0),
    x2_all = all(d$x2 > 0),
    x3_all = all(d$x3 > 0, na.rm = TRUE),
    x1_unique = length(unique(d$x1)),
    x2_unique = length(unique(d$x2)),
    x3_unique = length(unique(d$x3, na.rm = TRUE))
  )
  return(res)
}

analyze_block_20 <- function(d) {
  res <- list(
    x1_table = table(d$x1),
    x2_table = table(d$x2),
    x3_table = table(d$x3, useNA = "ifany"),
    x1_freq = table(d$x1),
    x2_freq = table(d$x2),
    x3_freq = table(d$x3, useNA = "ifany")
  )
  return(res)
}

analyze_block_21 <- function(d) {
  res <- list(
    x1_sd = sd(d$x1),
    x2_sd = sd(d$x2),
    x3_sd = sd(d$x3, na.rm = TRUE),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    x3_mean = mean(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_22 <- function(d) {
  res <- list(
    x1_median = median(d$x1),
    x2_median = median(d$x2),
    x3_median = median(d$x3, na.rm = TRUE),
    x1_q1 = quantile(d$x1, 0.25),
    x2_q1 = quantile(d$x2, 0.25),
    x3_q1 = quantile(d$x3, 0.25, na.rm = TRUE)
  )
  return(res)
}

analyze_block_23 <- function(d) {
  res <- list(
    x1_q3 = quantile(d$x1, 0.75),
    x2_q3 = quantile(d$x2, 0.75),
    x3_q3 = quantile(d$x3, 0.75, na.rm = TRUE),
    x1_range = range(d$x1),
    x2_range = range(d$x2),
    x3_range = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_24 <- function(d) {
  res <- list(
    x1_var = var(d$x1),
    x2_var = var(d$x2),
    x3_var = var(d$x3, na.rm = TRUE),
    x1_skew = moments::skewness(d$x1),
    x2_skew = moments::skewness(d$x2),
    x3_skew = moments::skewness(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_25 <- function(d) {
  res <- list(
    x1_kurt = moments::kurtosis(d$x1),
    x2_kurt = moments::kurtosis(d$x2),
    x3_kurt = moments::kurtosis(d$x3, na.rm = TRUE),
    x1_cor = cor(d$x1, d$x2),
    x2_cor = cor(d$x2, d$x3),
    x3_cor = cor(d$x1, d$x3)
  )
  return(res)
}

analyze_block_26 <- function(d) {
  res <- list(
    x1_cov = cov(d$x1, d$x2),
    x2_cov = cov(d$x2, d$x3),
    x3_cov = cov(d$x1, d$x3),
    x1_sum = sum(d$x1),
    x2_sum = sum(d$x2),
    x3_sum = sum(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_27 <- function(d) {
  res <- list(
    x1_prod = prod(d$x1),
    x2_prod = prod(d$x2),
    x3_prod = prod(d$x3, na.rm = TRUE),
    x1_min = min(d$x1),
    x2_min = min(d$x2),
    x3_min = min(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_28 <- function(d) {
  res <- list(
    x1_max = max(d$x1),
    x2_max = max(d$x2),
    x3_max = max(d$x3, na.rm = TRUE),
    x1_any = any(d$x1 > 0),
    x2_any = any(d$x2 > 0),
    x3_any = any(d$x3 > 0, na.rm = TRUE)
  )
  return(res)
}

analyze_block_29 <- function(d) {
  res <- list(
    x1_all = all(d$x1 > 0),
    x2_all = all(d$x2 > 0),
    x3_all = all(d$x3 > 0, na.rm = TRUE),
    x1_unique = length(unique(d$x1)),
    x2_unique = length(unique(d$x2)),
    x3_unique = length(unique(d$x3, na.rm = TRUE))
  )
  return(res)
}

analyze_block_30 <- function(d) {
  res <- list(
    x1_table = table(d$x1),
    x2_table = table(d$x2),
    x3_table = table(d$x3, useNA = "ifany"),
    x1_freq = table(d$x1),
    x2_freq = table(d$x2),
    x3_freq = table(d$x3, useNA = "ifany")
  )
  return(res)
}

# ---- data ----
set.seed(123)
d <- data.frame(
  x1 = rnorm(1000),
  x2 = rnorm(1000),
  x3 = rnorm(1000)
)

# ---- main ----
results <- list()
results[[1]] <- analyze_block_1(d)
results[[2]] <- analyze_block_2(d)
results[[3]] <- analyze_block_3(d)
results[[4]] <- analyze_block_4(d)
results[[5]] <- analyze_block_5(d)
results[[6]] <- analyze_block_6(d)
results[[7]] <- analyze_block_7(d)
results[[8]] <- analyze_block_8(d)
results[[9]] <- analyze_block_9(d)
results[[10]] <- analyze_block_10(d)
results[[11]] <- analyze_block_11(d)
results[[12]] <- analyze_block_12(d)
results[[13]] <- analyze_block_13(d)
results[[14]] <- analyze_block_14(d)
results[[15]] <- analyze_block_15(d)
results[[16]] <- analyze_block_16(d)
results[[17]] <- analyze_block_17(d)
results[[18]] <- analyze_block_18(d)
results[[19]] <- analyze_block_19(d)
results[[20]] <- analyze_block_20(d)
results[[21]] <- analyze_block_21(d)
results[[22]] <- analyze_block_22(d)
results[[23]] <- analyze_block_23(d)
results[[24]] <- analyze_block_24(d)
results[[25]] <- analyze_block_25(d)
results[[26]] <- analyze_block_26(d)
results[[27]] <- analyze_block_27(d)
results[[28]] <- analyze_block_28(d)
results[[29]] <- analyze_block_29(d)
results[[30]] <- analyze_block_30(d)

# Print results
print(results)

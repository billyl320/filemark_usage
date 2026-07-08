# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # [block 1]
  mean_x1 <- mean(d$x1)
  list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
  # [block 2]
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_3 <- function(d) {
  # [block 3]
  min_x1 <- min(d$x1)
  list(min_x1 = min_x1)
}

analyze_block_4 <- function(d) {
  # [block 4]
  max_x1 <- max(d$x1)
  list(max_x1 = max_x1)
}

analyze_block_5 <- function(d) {
  # [block 5]
  median_x1 <- median(d$x1)
  list(median_x1 = median_x1)
}

analyze_block_6 <- function(d) {
  # [block 6]
  IQR_x1 <- IQR(d$x1)
  list(IQR_x1 = IQR_x1)
}

analyze_block_7 <- function(d) {
  # [block 7]
  range_x1 <- range(d$x1)
  list(range_x1 = range_x1)
}

analyze_block_8 <- function(d) {
  # [block 8]
  summary_x1 <- summary(d$x1)
  list(summary_x1 = summary_x1)
}

analyze_block_9 <- function(d) {
  # [block 9]
  quantiles_x1 <- quantile(d$x1, probs = seq(0, 1, by = 0.25))
  list(quantiles_x1 = quantiles_x1)
}

analyze_block_10 <- function(d) {
  # [block 10]
  mad_x1 <- mad(d$x1)
  list(mad_x1 = mad_x1)
}

analyze_block_11 <- function(d) {
  # [block 11]
  cv_x1 <- sd(d$x1) / mean(d$x1)
  list(cv_x1 = cv_x1)
}

analyze_block_12 <- function(d) {
  # [block 12]
  skewness_x1 <- e1071::skewness(d$x1)
  list(skewness_x1 = skewness_x1)
}

analyze_block_13 <- function(d) {
  # [block 13]
  kurtosis_x1 <- e1071::kurtosis(d$x1)
  list(kurtosis_x1 = kurtosis_x1)
}

analyze_block_14 <- function(d) {
  # [block 14]
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_15 <- function(d) {
  # [block 15]
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_16 <- function(d) {
  # [block 16]
  prop <- mean(d$x1 > 1)
  list(prop = prop)
}

analyze_block_17 <- function(d) {
  # [block 17]
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_18 <- function(d) {
  # [block 18]
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_19 <- function(d) {
  # [block 19]
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_20 <- function(d) {
  # [block 20]
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_21 <- function(d) {
  # [block 21]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_22 <- function(d) {
  # [block 22]
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_23 <- function(d) {
  # [block 23]
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_24 <- function(d) {
  # [block 24]
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_25 <- function(d) {
  # [block 25]
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_26 <- function(d) {
  # [block 26]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_27 <- function(d) {
  # [block 27]
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_28 <- function(d) {
  # [block 28]
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_29 <- function(d) {
  # [block 29]
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_30 <- function(d) {
  # [block 30]
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_31 <- function(d) {
  # [block 31]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_32 <- function(d) {
  # [block 32]
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_33 <- function(d) {
  # [block 33]
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_34 <- function(d) {
  # [block 34]
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_35 <- function(d) {
  # [block 35]
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_36 <- function(d) {
  # [block 36]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_37 <- function(d) {
  # [block 37]
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_38 <- function(d) {
  # [block 38]
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_39 <- function(d) {
  # [block 39]
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_40 <- function(d) {
  # [block 40]
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_41 <- function(d) {
  # [block 41]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_42 <- function(d) {
  # [block 42]
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_43 <- function(d) {
  # [block 43]
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_44 <- function(d) {
  # [block 44]
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_45 <- function(d) {
  # [block 45]
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_46 <- function(d) {
  # [block 46]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_47 <- function(d) {
  # [block 47]
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_48 <- function(d) {
  # [block 48]
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

# ---- driver code ----
set.seed(123)  # for reproducibility

d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d)
)

# Print results
print(res_list)

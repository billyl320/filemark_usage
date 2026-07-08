# ---- make_data ----

make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analyze blocks ----

analyze_block_1 <- function(d) {
  mean_x1 <- mean(d$x1)
  list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_3 <- function(d) {
  prop_g_A <- sum(d$g == "A") / length(d$g)
  list(prop_g_A = prop_g_A)
}

analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_5 <- function(d) {
  t_test_res <- t.test(y ~ g, data = d)
  list(t_stat = t_test_res$statistic, p_value = t_test_res$p.value)
}

analyze_block_6 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

analyze_block_7 <- function(d) {
  mean_y <- mean(d$y)
  list(mean_y = mean_y)
}

analyze_block_8 <- function(d) {
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

analyze_block_9 <- function(d) {
  median_x1 <- median(d$x1)
  list(median_x1 = median_x1)
}

analyze_block_10 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  list(IQR_x2 = IQR_x2)
}

analyze_block_11 <- function(d) {
  range_y <- range(d$y)
  list(range_y = range_y)
}

analyze_block_12 <- function(d) {
  var_g <- table(d$g)
  list(var_g = var_g)
}

analyze_block_13 <- function(d) {
  sum_x1 <- sum(d$x1)
  list(sum_x1 = sum_x1)
}

analyze_block_14 <- function(d) {
  prod_y <- prod(d$y, na.rm = TRUE)
  list(prod_y = prod_y)
}

analyze_block_15 <- function(d) {
  min_x2 <- min(d$x2)
  list(min_x2 = min_x2)
}

analyze_block_16 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_17 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_18 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_19 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / length(d$x1)
  list(count = cnt, proportion = prop)
}

analyze_block_20 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

analyze_block_21 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mean = mu_x3, sd = sd_x3, range = range_x3)
}

analyze_block_22 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_23 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / length(d$x1)
  list(count = cnt, proportion = prop)
}

analyze_block_25 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

analyze_block_26 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mean = mu_x3, sd = sd_x3, range = range_x3)
}

analyze_block_27 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_28 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / length(d$x1)
  list(count = cnt, proportion = prop)
}

analyze_block_30 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

analyze_block_31 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mean = mu_x3, sd = sd_x3, range = range_x3)
}

analyze_block_32 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_33 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_34 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / length(d$x1)
  list(count = cnt, proportion = prop)
}

analyze_block_35 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

analyze_block_36 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mean = mu_x3, sd = sd_x3, range = range_x3)
}

analyze_block_37 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_38 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / length(d$x1)
  list(count = cnt, proportion = prop)
}

analyze_block_40 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

analyze_block_41 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mean = mu_x3, sd = sd_x3, range = range_x3)
}

analyze_block_42 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_43 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_44 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / length(d$x1)
  list(count = cnt, proportion = prop)
}

analyze_block_45 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

analyze_block_46 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mean = mu_x3, sd = sd_x3, range = range_x3)
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_48 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_49 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / length(d$x1)
  list(count = cnt, proportion = prop)
}

analyze_block_50 <- function(d) {
  lm_res <- lm(y ~ x1 + x2, data = d)
  summary(lm_res)$coefficients
}

# ---- driver code ----

set.seed(42)
d <- make_data()

results <- list(
  block_1 = analyze_block_1(d),
  block_2 = analyze_block_2(d),
  block_3 = analyze_block_3(d),
  block_4 = analyze_block_4(d),
  block_5 = analyze_block_5(d),
  block_6 = analyze_block_6(d),
  block_7 = analyze_block_7(d),
  block_8 = analyze_block_8(d),
  block_9 = analyze_block_9(d),
  block_10 = analyze_block_10(d),
  block_11 = analyze_block_11(d),
  block_12 = analyze_block_12(d),
  block_13 = analyze_block_13(d),
  block_14 = analyze_block_14(d),
  block_15 = analyze_block_15(d),
  block_16 = analyze_block_16(d),
  block_17 = analyze_block_17(d),
  block_18 = analyze_block_18(d),
  block_19 = analyze_block_19(d),
  block_20 = analyze_block_20(d),
  block_21 = analyze_block_21(d),
  block_22 = analyze_block_22(d),
  block_23 = analyze_block_23(d),
  block_24 = analyze_block_24(d),
  block_25 = analyze_block_25(d),
  block_26 = analyze_block_26(d),
  block_27 = analyze_block_27(d),
  block_28 = analyze_block_28(d),
  block_29 = analyze_block_29(d),
  block_30 = analyze_block_30(d),
  block_31 = analyze_block_31(d),
  block_32 = analyze_block_32(d),
  block_33 = analyze_block_33(d),
  block_34 = analyze_block_34(d),
  block_35 = analyze_block_35(d),
  block_36 = analyze_block_36(d),
  block_37 = analyze_block_37(d),
  block_38 = analyze_block_38(d),
  block_39 = analyze_block_39(d),
  block_40 = analyze_block_40(d),
  block_41 = analyze_block_41(d),
  block_42 = analyze_block_42(d),
  block_43 = analyze_block_43(d),
  block_44 = analyze_block_44(d),
  block_45 = analyze_block_45(d),
  block_46 = analyze_block_46(d),
  block_47 = analyze_block_47(d),
  block_48 = analyze_block_48(d),
  block_49 = analyze_block_49(d),
  block_50 = analyze_block_50(d)
)

# Print results
print(results)

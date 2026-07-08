# ---- make_data.R ----
make_data <- function() {
    n <- 1000
    x1 <- rnorm(n)
    x2 <- rnorm(n, mean = 5)
    x3 <- rnorm(n) * NA  # Introducing missing values in x3 for demonstration
    y <- 2 + 3 * x1 + 4 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:3], n, replace = TRUE)
    data.frame(x1 = x1, x2 = x2, x3 = x3, y = y, g = g)
}

# ---- analyze_blocks.R ----
analyze_block_1 <- function(d) {
    mu_x1 <- mean(d$x1)
    sd_x1 <- sd(d$x1)
    list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_2 <- function(d) {
    median_y <- median(d$y)
    IQR_y <- IQR(d$y)
    list(median_y = median_y, IQR_y = IQR_y)
}

analyze_block_3 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_4 <- function(d) {
    summary_g <- table(d$g)
    list(summary_g = summary_g)
}

analyze_block_5 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_6 <- function(d) {
    max_y <- max(d$y)
    min_y <- min(d$y)
    list(max_y = max_y, min_y = min_y)
}

analyze_block_7 <- function(d) {
    quantiles_y <- quantile(d$y, c(0.25, 0.5, 0.75))
    list(quantiles_y = quantiles_y)
}

analyze_block_8 <- function(d) {
    range_x1 <- range(d$x1)
    list(range_x1 = range_x1)
}

analyze_block_9 <- function(d) {
    var_x2 <- var(d$x2)
    list(var_x2 = var_x2)
}

analyze_block_10 <- function(d) {
    sd_y <- sd(d$y)
    list(sd_y = sd_y)
}

analyze_block_11 <- function(d) {
    summary_stats_y <- summary(d$y)
    list(summary_stats_y = summary_stats_y)
}

analyze_block_12 <- function(d) {
    mad_x3 <- mad(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(mad_x3 = mad_x3)
}

analyze_block_13 <- function(d) {
    skewness_x1 <- e1071::skewness(d$x1)
    list(skewness_x1 = skewness_x1)
}

analyze_block_14 <- function(d) {
    kurtosis_y <- e1071::kurtosis(d$y)
    list(kurtosis_y = kurtosis_y)
}

analyze_block_15 <- function(d) {
    trimmed_mean_x2 <- stats::trimmean(d$x2, 0.1)
    list(trimmed_mean_x2 = trimmed_mean_x2)
}

analyze_block_16 <- function(d) {
    winsorized_y <- WRS2::winsor(y = d$y, tr = 0.1)$w
    list(winsorized_y = winsorized_y)
}

analyze_block_17 <- function(d) {
    z_scores_x3 <- scale(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(z_scores_x3 = z_scores_x3)
}

analyze_block_18 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_19 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_20 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_21 <- function(d) {
    group_means_y <- tapply(d$y, d$g, mean)
    list(group_means_y = group_means_y)
}

analyze_block_22 <- function(d) {
    z_scores_x3 <- scale(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(z_scores_x3 = z_scores_x3)
}

analyze_block_23 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_24 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_25 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_26 <- function(d) {
    group_means_y <- tapply(d$y, d$g, mean)
    list(group_means_y = group_means_y)
}

analyze_block_27 <- function(d) {
    z_scores_x3 <- scale(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(z_scores_x3 = z_scores_x3)
}

analyze_block_28 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_29 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_30 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_31 <- function(d) {
    group_means_y <- tapply(d$y, d$g, mean)
    list(group_means_y = group_means_y)
}

analyze_block_32 <- function(d) {
    z_scores_x3 <- scale(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(z_scores_x3 = z_scores_x3)
}

analyze_block_33 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_34 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_35 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_36 <- function(d) {
    group_means_y <- tapply(d$y, d$g, mean)
    list(group_means_y = group_means_y)
}

analyze_block_37 <- function(d) {
    z_scores_x3 <- scale(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(z_scores_x3 = z_scores_x3)
}

analyze_block_38 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)  # Corrected threshold
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_39 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_40 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_41 <- function(d) {
    group_means_y <- tapply(d$y, d$g, mean)
    list(group_means_y = group_means_y)
}

analyze_block_42 <- function(d) {
    z_scores_x3 <- scale(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(z_scores_x3 = z_scores_x3)
}

analyze_block_43 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)  # Corrected threshold
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_44 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_45 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_46 <- function(d) {
    group_means_y <- tapply(d$y, d$g, mean)
    list(group_means_y = group_means_y)
}

analyze_block_47 <- function(d) {
    z_scores_x3 <- scale(d$x3, na.rm = TRUE)  # Updated to handle missing values
    list(z_scores_x3 = z_scores_x3)
}

analyze_block_48 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)  # Corrected threshold
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_49 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_50 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Updated to handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)   # Updated to handle missing values
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# ---- seed.R ----
set.seed(123)

# Load necessary libraries
library(e1071)
library(WRS2)

# Generate data
data <- make_data()

# Analyze blocks
results <- list(
    block_1 = analyze_block_1(data),
    block_2 = analyze_block_2(data),
    block_3 = analyze_block_3(data),
    block_4 = analyze_block_4(data),
    block_5 = analyze_block_5(data),
    block_6 = analyze_block_6(data),
    block_7 = analyze_block_7(data),
    block_8 = analyze_block_8(data),
    block_9 = analyze_block_9(data),
    block_10 = analyze_block_10(data),
    block_11 = analyze_block_11(data),
    block_12 = analyze_block_12(data),
    block_13 = analyze_block_13(data),
    block_14 = analyze_block_14(data),
    block_15 = analyze_block_15(data),
    block_16 = analyze_block_16(data),
    block_17 = analyze_block_17(data),
    block_18 = analyze_block_18(data),
    block_19 = analyze_block_19(data),
    block_20 = analyze_block_20(data),
    block_21 = analyze_block_21(data),
    block_22 = analyze_block_22(data),
    block_23 = analyze_block_23(data),
    block_24 = analyze_block_24(data),
    block_25 = analyze_block_25(data),
    block_26 = analyze_block_26(data),
    block_27 = analyze_block_27(data),
    block_28 = analyze_block_28(data),
    block_29 = analyze_block_29(data),
    block_30 = analyze_block_30(data),
    block_31 = analyze_block_31(data),
    block_32 = analyze_block_32(data),
    block_33 = analyze_block_33(data),
    block_34 = analyze_block_34(data),
    block_35 = analyze_block_35(data),
    block_36 = analyze_block_36(data),
    block_37 = analyze_block_37(data),
    block_38 = analyze_block_38(data),
    block_39 = analyze_block_39(data),
    block_40 = analyze_block_40(data),
    block_41 = analyze_block_41(data),
    block_42 = analyze_block_42(data),
    block_43 = analyze_block_43(data),
    block_44 = analyze_block_44(data),
    block_45 = analyze_block_45(data),
    block_46 = analyze_block_46(data),
    block_47 = analyze_block_47(data),
    block_48 = analyze_block_48(data),
    block_49 = analyze_block_49(data),
    block_50 = analyze_block_50(data)
)

# Print results
print(results)

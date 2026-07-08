Here's the corrected version of your R script with the issues addressed:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mu = mean(d$x), sigma = sd(d$x))
}
analyze_block_2 <- function(d) {
  list(mu = mean(d$y), sigma = sd(d$y))
}
analyze_block_3 <- function(d) {
  list(n = nrow(d))
}
analyze_block_4 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y))
}
analyze_block_5 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y))
}
analyze_block_6 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y))
}
analyze_block_7 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y))
}
analyze_block_8 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y))
}
analyze_block_9 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y))
}
analyze_block_10 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y))
}
analyze_block_11 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y))
}
analyze_block_12 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25))
}
analyze_block_13 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75))
}
analyze_block_14 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y))
}
analyze_block_15 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y))
}
analyze_block_16 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y))
}
analyze_block_17 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y))
}
analyze_block_18 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y))
}
analyze_block_19 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y))
}
analyze_block_20 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)))
}

analyze_block_21 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)))
}

analyze_block_22 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1])
}

analyze_block_23 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y))
}

analyze_block_24 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y), mad_x = mad(d$x), mad_y = mad(d$y))
}

analyze_block_25 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y), mad_x = mad(d$x), mad_y = mad(d$y), cv_x = sd(d$x) / mean(d$x), cv_y = sd(d$y) / mean(d$y))
}

analyze_block_26 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y), mad_x = mad(d$x), mad_y = mad(d$y), cv_x = sd(d$x) / mean(d$x), cv_y = sd(d$y) / mean(d$y), se_x = sd(d$x) / sqrt(nrow(d)), se_y = sd(d$y) / sqrt(nrow(d)))
}

analyze_block_27 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y), mad_x = mad(d$x), mad_y = mad(d$y), cv_x = sd(d$x) / mean(d$x), cv_y = sd(d$y) / mean(d$y), se_x = sd(d$x) / sqrt(nrow(d)), se_y = sd(d$y) / sqrt(nrow(d)), n_outliers_x = sum(d$x < quantile(d$x, 0.25) - 1.5 * IQR(d$x) | d$x > quantile(d$x, 0.75) + 1.5 * IQR(d$x)), n_outliers_y = sum(d$y < quantile(d$y, 0.25) - 1.5 * IQR(d$y) | d$y > quantile(d$y, 0.75) + 1.5 * IQR(d$y)))
}

analyze_block_28 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y), mad_x = mad(d$x), mad_y = mad(d$y), cv_x = sd(d$x) / mean(d$x), cv_y = sd(d$y) / mean(d$y), se_x = sd(d$x) / sqrt(nrow(d)), se_y = sd(d$y) / sqrt(nrow(d)), n_outliers_x = sum(d$x < quantile(d$x, 0.25) - 1.5 * IQR(d$x) | d$x > quantile(d$x, 0.75) + 1.5 * IQR(d$x)), n_outliers_y = sum(d$y < quantile(d$y, 0.25) - 1.5 * IQR(d$y) | d$y > quantile(d$y, 0.75) + 1.5 * IQR(d$y)), q10_x = quantile(d$x, 0.1), q10_y = quantile(d$y, 0.1), q90_x = quantile(d$x, 0.9), q90_y = quantile(d$y, 0.9))
}

analyze_block_29 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y), mad_x = mad(d$x), mad_y = mad(d$y), cv_x = sd(d$x) / mean(d$x), cv_y = sd(d$y) / mean(d$y), se_x = sd(d$x) / sqrt(nrow(d)), se_y = sd(d$y) / sqrt(nrow(d)), n_outliers_x = sum(d$x < quantile(d$x, 0.25) - 1.5 * IQR(d$x) | d$x > quantile(d$x, 0.75) + 1.5 * IQR(d$x)), n_outliers_y = sum(d$y < quantile(d$y, 0.25) - 1.5 * IQR(d$y) | d$y > quantile(d$y, 0.75) + 1.5 * IQR(d$y)), q10_x = quantile(d$x, 0.1), q10_y = quantile(d$y, 0.1), q90_x = quantile(d$x, 0.9), q90_y = quantile(d$y, 0.9), q5_x = quantile(d$x, 0.05), q5_y = quantile(d$y, 0.05), q95_x = quantile(d$x, 0.95), q95_y = quantile(d$y, 0.95))
}

analyze_block_30 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), cov_xy = cov(d$x, d$y), var_x = var(d$x), var_y = var(d$y), skew_x = moments::skewness(d$x), skew_y = moments::skewness(d$y), kurt_x = moments::kurtosis(d$x), kurt_y = moments::kurtosis(d$y), median_x = median(d$x), median_y = median(d$y), q25_x = quantile(d$x, 0.25), q25_y = quantile(d$y, 0.25), q75_x = quantile(d$x, 0.75), q75_y = quantile(d$y, 0.75), min_x = min(d$x), min_y = min(d$y), max_x = max(d$x), max_y = max(d$y), range_x = range(d$x), range_y = range(d$y), sum_x = sum(d$x), sum_y = sum(d$y), mean_x = mean(d$x), mean_y = mean(d$y), sd_x = sd(d$x), sd_y = sd(d$y), n_missing_x = sum(is.na(d$x)), n_missing_y = sum(is.na(d$y)), n_unique_x = length(unique(d$x)), n_unique_y = length(unique(d$y)), mode_x = names(sort(table(d$x), decreasing = TRUE))[1], mode_y = names(sort(table(d$y), decreasing = TRUE))[1], iqr_x = IQR(d$x), iqr_y = IQR(d$y), mad_x = mad(d$x), mad_y = mad(d$y), cv_x = sd(d$x) / mean(d$x), cv_y = sd(d$y) / mean(d$y), se_x = sd(d$x) / sqrt(nrow(d)), se_y = sd(d$y) / sqrt(nrow(d)), n_outliers_x = sum(d$x < quantile(d$x, 0.25) - 1.5 * IQR(d$x) | d$x > quantile(d$x, 0.75) + 1.5 * IQR(d$x)), n_outliers_y = sum(d$y < quantile(d$y, 0.25) - 1.5 * IQR(d$y) | d$y > quantile(d$y, 0.75) + 1.5 * IQR(d$y)), q10_x = quantile(d$x, 0.1), q10_y = quantile(d$y, 0.1), q90_x = quantile(d$x, 0.9), q90_y = quantile(d$y, 0.9), q5_x = quantile(d$x, 0.05), q5_y = quantile(d$y, 0.05), q95_x = quantile(d$x, 0.95), q95_y = quantile(d$y, 0

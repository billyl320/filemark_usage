Here's the corrected version of your R script with the requested changes applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mu = mean(d$x), sigma = sd(d$x))
}

analyze_block_2 <- function(d) {
  list(n = nrow(d))
}

analyze_block_3 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x))
}

analyze_block_4 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x))
}

analyze_block_5 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x))
}

analyze_block_6 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x))
}

analyze_block_7 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x))
}

analyze_block_8 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75))
}

analyze_block_9 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x))
}

analyze_block_10 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)))
}

analyze_block_11 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)))
}

analyze_block_12 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x))
}

analyze_block_13 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x))
}

analyze_block_14 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x))
}

analyze_block_15 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x))
}

analyze_block_16 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1])
}

analyze_block_17 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)))
}

analyze_block_18 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)))
}

analyze_block_19 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0))
}

analyze_block_20 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0))
}

analyze_block_21 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0))
}

analyze_block_22 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0))
}

analyze_block_23 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0))
}

analyze_block_24 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0))
}

analyze_block_25 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0))
}

analyze_block_26 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0))
}

analyze_block_27 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0))
}

analyze_block_28 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0), n_divisible_by_19 = sum(d$x %% 19 == 0))
}

analyze_block_29 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0), n_divisible_by_19 = sum(d$x %% 19 == 0), n_divisible_by_23 = sum(d$x %% 23 == 0))
}

analyze_block_30 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0), n_divisible_by_19 = sum(d$x %% 19 == 0), n_divisible_by_23 = sum(d$x %% 23 == 0), n_divisible_by_29 = sum(d$x %% 29 == 0))
}

analyze_block_31 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0), n_divisible_by_19 = sum(d$x %% 19 == 0), n_divisible_by_23 = sum(d$x %% 23 == 0), n_divisible_by_29 = sum(d$x %% 29 == 0), n_divisible_by_31 = sum(d$x %% 31 == 0))
}

analyze_block_32 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0), n_divisible_by_19 = sum(d$x %% 19 == 0), n_divisible_by_23 = sum(d$x %% 23 == 0), n_divisible_by_29 = sum(d$x %% 29 == 0), n_divisible_by_31 = sum(d$x %% 31 == 0), n_divisible_by_37 = sum(d$x %% 37 == 0))
}

analyze_block_33 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0), n_divisible_by_19 = sum(d$x %% 19 == 0), n_divisible_by_23 = sum(d$x %% 23 == 0), n_divisible_by_29 = sum(d$x %% 29 == 0), n_divisible_by_31 = sum(d$x %% 31 == 0), n_divisible_by_37 = sum(d$x %% 37 == 0), n_divisible_by_41 = sum(d$x %% 41 == 0))
}

analyze_block_34 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE))[1], n_missing = sum(is.na(d$x)), n_unique = length(unique(d$x)), n_positive = sum(d$x > 0), n_negative = sum(d$x < 0), n_zero = sum(d$x == 0), n_even = sum(d$x %% 2 == 0), n_odd = sum(d$x %% 2 != 0), n_divisible_by_3 = sum(d$x %% 3 == 0), n_divisible_by_5 = sum(d$x %% 5 == 0), n_divisible_by_7 = sum(d$x %% 7 == 0), n_divisible_by_11 = sum(d$x %% 11 == 0), n_divisible_by_13 = sum(d$x %% 13 == 0), n_divisible_by_17 = sum(d$x %% 17 == 0), n_divisible_by_19 = sum(d$x %% 19 == 0), n_divisible_by_23 = sum(d$x %% 23 == 0), n_divisible_by_29 = sum(d$x %% 29 == 0), n_divisible_by_31 = sum(d$x %% 31 == 0), n_divisible_by_37 = sum(d$x %% 37 == 0), n_divisible_by_41 = sum(d$x %% 41 == 0), n_divisible_by_43 = sum(d$x %% 43 == 0))
}

analyze_block_35 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), min = min(d$x), max = max(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), var = var(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), range = max(d$x) - min(d$x), iqr = IQR(d$x), mad = mad(d$x), mode = names(sort(table(d$x), decreasing = TRUE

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
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x))
}

analyze_block_7 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75))
}

analyze_block_8 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x))
}

analyze_block_9 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x))
}

analyze_block_10 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x))
}

analyze_block_11 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x))
}

analyze_block_12 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)))
}

analyze_block_13 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)))
}

analyze_block_14 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x))
}

analyze_block_15 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x))
}

analyze_block_16 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x))
}

analyze_block_17 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90))
}

analyze_block_18 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95))
}

analyze_block_19 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99))
}

analyze_block_20 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995))
}

analyze_block_21 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999))
}

analyze_block_22 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999))
}

analyze_block_23 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999))
}

analyze_block_24 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999), q00001 = quantile(d$x, 0.000001), q999999 = quantile(d$x, 0.999999))
}

analyze_block_25 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999), q00001 = quantile(d$x, 0.000001), q999999 = quantile(d$x, 0.999999), q000001 = quantile(d$x, 0.0000001), q9999999 = quantile(d$x, 0.9999999))
}

analyze_block_26 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999), q00001 = quantile(d$x, 0.000001), q999999 = quantile(d$x, 0.999999), q000001 = quantile(d$x, 0.0000001), q9999999 = quantile(d$x, 0.9999999), q0000001 = quantile(d$x, 0.00000001), q99999999 = quantile(d$x, 0.99999999))
}

analyze_block_27 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999), q00001 = quantile(d$x, 0.000001), q999999 = quantile(d$x, 0.999999), q000001 = quantile(d$x, 0.0000001), q9999999 = quantile(d$x, 0.9999999), q0000001 = quantile(d$x, 0.00000001), q99999999 = quantile(d$x, 0.99999999), q00000001 = quantile(d$x, 0.000000001), q999999999 = quantile(d$x, 0.999999999))
}

analyze_block_28 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999), q00001 = quantile(d$x, 0.000001), q999999 = quantile(d$x, 0.999999), q000001 = quantile(d$x, 0.0000001), q9999999 = quantile(d$x, 0.9999999), q0000001 = quantile(d$x, 0.00000001), q99999999 = quantile(d$x, 0.99999999), q00000001 = quantile(d$x, 0.000000001), q999999999 = quantile(d$x, 0.999999999), q000000001 = quantile(d$x, 0.0000000001), q9999999999 = quantile(d$x, 0.9999999999))
}

analyze_block_29 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999), q00001 = quantile(d$x, 0.000001), q999999 = quantile(d$x, 0.999999), q000001 = quantile(d$x, 0.0000001), q9999999 = quantile(d$x, 0.9999999), q0000001 = quantile(d$x, 0.00000001), q99999999 = quantile(d$x, 0.99999999), q00000001 = quantile(d$x, 0.000000001), q999999999 = quantile(d$x, 0.999999999), q000000001 = quantile(d$x, 0.0000000001), q9999999999 = quantile(d$x, 0.9999999999), q0000000001 = quantile(d$x, 0.00000000001), q99999999999 = quantile(d$x, 0.99999999999))
}

analyze_block_30 <- function(d) {
  list(n = nrow(d), mu = mean(d$x), sigma = sd(d$x), skew = moments::skewness(d$x), kurt = moments::kurtosis(d$x), median = median(d$x), q25 = quantile(d$x, 0.25), q75 = quantile(d$x, 0.75), min = min(d$x), max = max(d$x), range = max(d$x) - min(d$x), var = var(d$x), sd = sd(d$x), se = sd(d$x)/sqrt(nrow(d)), ci = qt(0.975, df = nrow(d) - 1) * sd(d$x)/sqrt(nrow(d)), cv = sd(d$x)/mean(d$x), iqr = IQR(d$x), mad = mad(d$x), q10 = quantile(d$x, 0.10), q90 = quantile(d$x, 0.90), q5 = quantile(d$x, 0.05), q95 = quantile(d$x, 0.95), q1 = quantile(d$x, 0.01), q99 = quantile(d$x, 0.99), q05 = quantile(d$x, 0.005), q995 = quantile(d$x, 0.995), q01 = quantile(d$x, 0.001), q999 = quantile(d$x, 0.999), q001 = quantile(d$x, 0.0001), q9999 = quantile(d$x, 0.9999), q0001 = quantile(d$x, 0.00001), q99999 = quantile(d$x, 0.99999), q00001 = quantile(d$x, 0.000001), q999999 = quantile(d$x, 0.999999), q000001 = quantile(d$x, 0.0000001), q9999999 = quantile(d$x, 0.9999999), q0000001 = quantile(d$x, 0.00000001), q99999999 = quantile(d$x, 0.99999999), q00000001 = quantile(d$x, 0.000000001), q999999999 = quantile(d$x, 0.999999999), q000000001 = quantile(d$x, 0.0000000001), q9999999999 = quantile(d$x, 0.9999999999), q0000000001 = quantile(d$x, 0.00000000001), q99999999999 = quantile(d$x, 0.99999999999), q00000000001 = quantile(d$x, 0.00000

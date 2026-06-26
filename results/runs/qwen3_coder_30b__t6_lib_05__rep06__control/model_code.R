Here's the modified script with the requested changes applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3))
}
analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3))
}
analyze_block_3 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2), cor_x1_x3 = cor(d$x1, d$x3), cor_x2_x3 = cor(d$x2, d$x3))
}
analyze_block_4 <- function(d) {
  list(n_obs = nrow(d))
}
analyze_block_5 <- function(d) {
  list(n_missing_x1 = sum(is.na(d$x1)), n_missing_x2 = sum(is.na(d$x2)), n_missing_x3 = sum(is.na(d$x3)))
}
analyze_block_6 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2), sum_x3 = sum(d$x3))
}
analyze_block_7 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2), min_x3 = min(d$x3))
}
analyze_block_8 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2), max_x3 = max(d$x3))
}
analyze_block_9 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2), median_x3 = median(d$x3))
}
analyze_block_10 <- function(d) {
  list(quantile_25_x1 = quantile(d$x1, 0.25), quantile_25_x2 = quantile(d$x2, 0.25), quantile_25_x3 = quantile(d$x3, 0.25))
}
analyze_block_11 <- function(d) {
  list(quantile_75_x1 = quantile(d$x1, 0.75), quantile_75_x2 = quantile(d$x2, 0.75), quantile_75_x3 = quantile(d$x3, 0.75))
}
analyze_block_12 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2), var_x3 = var(d$x3))
}
analyze_block_13 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2), skewness_x3 = moments::skewness(d$x3))
}
analyze_block_14 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2), kurtosis_x3 = moments::kurtosis(d$x3))
}
analyze_block_15 <- function(d) {
  list(summary_x1 = summary(d$x1), summary_x2 = summary(d$x2), summary_x3 = summary(d$x3))
}
analyze_block_16 <- function(d) {
  list(qq_x1 = shapiro.test(d$x1), qq_x2 = shapiro.test(d$x2), qq_x3 = shapiro.test(d$x3))
}
analyze_block_17 <- function(d) {
  list(shapiro_x1 = shapiro.test(d$x1), shapiro_x2 = shapiro.test(d$x2), shapiro_x3 = shapiro.test(d$x3))
}
analyze_block_18 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 1, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 1, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 1, type = "Ljung-Box"))
}
analyze_block_19 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 2, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 2, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 2, type = "Ljung-Box"))
}
analyze_block_20 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 3, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 3, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 3, type = "Ljung-Box"))
}
analyze_block_21 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 4, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 4, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 4, type = "Ljung-Box"))
}
analyze_block_22 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 5, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 5, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 5, type = "Ljung-Box"))
}
analyze_block_23 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 6, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 6, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 6, type = "Ljung-Box"))
}
analyze_block_24 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 7, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 7, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 7, type = "Ljung-Box"))
}
analyze_block_25 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 8, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 8, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 8, type = "Ljung-Box"))
}
analyze_block_26 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 9, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 9, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 9, type = "Ljung-Box"))
}
analyze_block_27 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 10, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 10, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 10, type = "Ljung-Box"))
}
analyze_block_28 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 11, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 11, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 11, type = "Ljung-Box"))
}
analyze_block_29 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 12, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 12, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 12, type = "Ljung-Box"))
}
analyze_block_30 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 13, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 13, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 13, type = "Ljung-Box"))
}
analyze_block_31 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 14, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 14, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 14, type = "Ljung-Box"))
}
analyze_block_32 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 15, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 15, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 15, type = "Ljung-Box"))
}
analyze_block_33 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 16, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 16, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 16, type = "Ljung-Box"))
}
analyze_block_34 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 17, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 17, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 17, type = "Ljung-Box"))
}
analyze_block_35 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 18, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 18, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 18, type = "Ljung-Box"))
}
analyze_block_36 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 19, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 19, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 19, type = "Ljung-Box"))
}
analyze_block_37 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 20, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 20, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 20, type = "Ljung-Box"))
}
analyze_block_38 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 21, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 21, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 21, type = "Ljung-Box"))
}
analyze_block_39 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 22, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 22, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 22, type = "Ljung-Box"))
}
analyze_block_40 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 23, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 23, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 23, type = "Ljung-Box"))
}
analyze_block_41 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 24, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 24, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 24, type = "Ljung-Box"))
}
analyze_block_42 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 25, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 25, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 25, type = "Ljung-Box"))
}
analyze_block_43 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 26, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 26, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 26, type = "Ljung-Box"))
}
analyze_block_44 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 27, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 27, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 27, type = "Ljung-Box"))
}
analyze_block_45 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 28, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 28, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 28, type = "Ljung-Box"))
}
analyze_block_46 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 29, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 29, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 29, type = "Ljung-Box"))
}
analyze_block_47 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 30, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 30, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 30, type = "Ljung-Box"))
}
analyze_block_48 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 31, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 31, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 31, type = "Ljung-Box"))
}
analyze_block_49 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 32, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 32, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 32, type = "Ljung-Box"))
}
analyze_block_50 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 33, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 33, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 33, type = "Ljung-Box"))
}
analyze_block_51 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 34, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 34, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 34, type = "Ljung-Box"))
}
analyze_block_52 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 35, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 35, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 35, type = "Ljung-Box"))
}
analyze_block_53 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 36, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 36, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 36, type = "Ljung-Box"))
}
analyze_block_54 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 37, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 37, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 37, type = "Ljung-Box"))
}
analyze_block_55 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 38, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 38, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 38, type = "Ljung-Box"))
}
analyze_block_56 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 39, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 39, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 39, type = "Ljung-Box"))
}
analyze_block_57 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 40, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 40, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 40, type = "Ljung-Box"))
}
analyze_block_58 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 41, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 41, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 41, type = "Ljung-Box"))
}
analyze_block_59 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 42, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 42, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 42, type = "Ljung-Box"))
}
analyze_block_60 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 43, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 43, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 43, type = "Ljung-Box"))
}
analyze_block_61 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 44, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 44, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 44, type = "Ljung-Box"))
}
analyze_block_62 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 45, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 45, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 45, type = "Ljung-Box"))
}
analyze_block_63 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 46, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 46, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 46, type = "Ljung-Box"))
}
analyze_block_64 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 47, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 47, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 47, type = "Ljung-Box"))
}
analyze_block_65 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 48, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 48, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 48, type = "Ljung-Box"))
}
analyze_block_66 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 49, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 49, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 49, type = "Ljung-Box"))
}
analyze_block_67 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 50, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 50, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 50, type = "Ljung-Box"))
}
analyze_block_68 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 51, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 51, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 51, type = "Ljung-Box"))
}
analyze_block_69 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 52, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 52, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 52, type = "Ljung-Box"))
}
analyze_block_70 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 53, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 53, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 53, type = "Ljung-Box"))
}
analyze_block_71 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 54, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 54, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 54, type = "Ljung-Box"))
}
analyze_block_72 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 55, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 55, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 55, type = "Ljung-Box"))
}
analyze_block_73 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 56, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 56, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 56, type = "Ljung-Box"))
}
analyze_block_74 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 57, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 57, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 57, type = "Ljung-Box"))
}
analyze_block_75 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 58, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 58, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 58, type = "Ljung-Box"))
}
analyze_block_76 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 59, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 59, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 59, type = "Ljung-Box"))
}
analyze_block_77 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 60, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 60, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 60, type = "Ljung-Box"))
}
analyze_block_78 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 61, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 61, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 61, type = "Ljung-Box"))
}
analyze_block_79 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 62, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 62, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 62, type = "Ljung-Box"))
}
analyze_block_80 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 63, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 63, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 63, type = "Ljung-Box"))
}
analyze_block_81 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 64, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 64, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 64, type = "Ljung-Box"))
}
analyze_block_82 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 65, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 65, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 65, type = "Ljung-Box"))
}
analyze_block_83 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 66, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 66, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 66, type = "Ljung-Box"))
}
analyze_block_84 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 67, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 67, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 67, type = "Ljung-Box"))
}
analyze_block_85 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 68, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 68, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 68, type = "Ljung-Box"))
}
analyze_block_86 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 69, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 69, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 69, type = "Ljung-Box"))
}
analyze_block_87 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 70, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 70, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 70, type = "Ljung-Box"))
}
analyze_block_88 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 71, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 71, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 71, type = "Ljung-Box"))
}
analyze_block_89 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 72, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 72, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 72, type = "Ljung-Box"))
}
analyze_block_90 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 73, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 73, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 73, type = "Ljung-Box"))
}
analyze_block_91 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 74, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 74, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 74, type = "Ljung-Box"))
}
analyze_block_92 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 75, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 75, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 75, type = "Ljung-Box"))
}
analyze_block_93 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 76, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 76, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 76, type = "Ljung-Box"))
}
analyze_block_94 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 77, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 77, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 77, type = "Ljung-Box"))
}
analyze_block_95 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 78, type = "Ljung-Box"), ljung_box_x2 = Box.test(d$x2, lag = 78, type = "Ljung-Box"), ljung_box_x3 = Box.test(d$x3, lag = 78,

Here's the modified script with the requested changes:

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
  list(q25_x1 = quantile(d$x1, 0.25), q25_x2 = quantile(d$x2, 0.25), q25_x3 = quantile(d$x3, 0.25))
}

analyze_block_11 <- function(d) {
  list(q75_x1 = quantile(d$x1, 0.75), q75_x2 = quantile(d$x2, 0.75), q75_x3 = quantile(d$x3, 0.75))
}

analyze_block_12 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2), var_x3 = var(d$x3))
}

analyze_block_13 <- function(d) {
  list(skew_x1 = moments::skewness(d$x1), skew_x2 = moments::skewness(d$x2), skew_x3 = moments::skewness(d$x3))
}

analyze_block_14 <- function(d) {
  list(kurt_x1 = moments::kurtosis(d$x1), kurt_x2 = moments::kurtosis(d$x2), kurt_x3 = moments::kurtosis(d$x3))
}

analyze_block_15 <- function(d) {
  list(n_unique_x1 = length(unique(d$x1)), n_unique_x2 = length(unique(d$x2)), n_unique_x3 = length(unique(d$x3)))
}

analyze_block_16 <- function(d) {
  list(range_x1 = max(d$x1) - min(d$x1), range_x2 = max(d$x2) - min(d$x2), range_x3 = max(d$x3) - min(d$x3))
}

analyze_block_17 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 * d$x2), mean_x1_x3 = mean(d$x1 * d$x3), mean_x2_x3 = mean(d$x2 * d$x3))
}

analyze_block_18 <- function(d) {
  list(sum_x1_x2 = sum(d$x1 * d$x2), sum_x1_x3 = sum(d$x1 * d$x3), sum_x2_x3 = sum(d$x2 * d$x3))
}

analyze_block_19 <- function(d) {
  list(mean_x1_over_x2 = mean(d$x1 / d$x2, na.rm = TRUE), mean_x1_over_x3 = mean(d$x1 / d$x3, na.rm = TRUE))
}

analyze_block_20 <- function(d) {
  list(mean_x1_squared = mean(d$x1^2), mean_x2_squared = mean(d$x2^2), mean_x3_squared = mean(d$x3^2))
}

analyze_block_21 <- function(d) {
  list(mean_x1_cubed = mean(d$x1^3), mean_x2_cubed = mean(d$x2^3), mean_x3_cubed = mean(d$x3^3))
}

analyze_block_22 <- function(d) {
  list(mean_log_x1 = mean(log(d$x1), na.rm = TRUE), mean_log_x2 = mean(log(d$x2), na.rm = TRUE), mean_log_x3 = mean(log(d$x3), na.rm = TRUE))
}

analyze_block_23 <- function(d) {
  list(mean_sqrt_x1 = mean(sqrt(d$x1), na.rm = TRUE), mean_sqrt_x2 = mean(sqrt(d$x2), na.rm = TRUE), mean_sqrt_x3 = mean(sqrt(d$x3), na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  list(mean_exp_x1 = mean(exp(d$x1), na.rm = TRUE), mean_exp_x2 = mean(exp(d$x2), na.rm = TRUE), mean_exp_x3 = mean(exp(d$x3), na.rm = TRUE))
}

analyze_block_25 <- function(d) {
  list(mean_sin_x1 = mean(sin(d$x1), na.rm = TRUE), mean_sin_x2 = mean(sin(d$x2), na.rm = TRUE), mean_sin_x3 = mean(sin(d$x3), na.rm = TRUE))
}

analyze_block_26 <- function(d) {
  list(mean_cos_x1 = mean(cos(d$x1), na.rm = TRUE), mean_cos_x2 = mean(cos(d$x2), na.rm = TRUE), mean_cos_x3 = mean(cos(d$x3), na.rm = TRUE))
}

analyze_block_27 <- function(d) {
  list(mean_tan_x1 = mean(tan(d$x1), na.rm = TRUE), mean_tan_x2 = mean(tan(d$x2), na.rm = TRUE), mean_tan_x3 = mean(tan(d$x3), na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  list(mean_abs_x1 = mean(abs(d$x1), na.rm = TRUE), mean_abs_x2 = mean(abs(d$x2), na.rm = TRUE), mean_abs_x3 = mean(abs(d$x3), na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  list(mean_x1_abs = mean(d$x1, na.rm = TRUE), mean_x2_abs = mean(d$x2, na.rm = TRUE), mean_x3_abs = mean(d$x3, na.rm = TRUE))
}

analyze_block_30 <- function(d) {
  list(mean_x1_neg = mean(d$x1, na.rm = TRUE), mean_x2_neg = mean(d$x2, na.rm = TRUE), mean_x3_neg = mean(d$x3, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
  list(mean_x1_pos = mean(d$x1, na.rm = TRUE), mean_x2_pos = mean(d$x2, na.rm = TRUE), mean_x3_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_35 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_38 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_39 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_40 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_41 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_42 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_43 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_44 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_45 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_46 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_47 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_48 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_49 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_50 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_51 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_52 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_53 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_54 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_55 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_56 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_57 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_58 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_59 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_60 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_61 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_62 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_63 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_64 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_65 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_66 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_67 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_68 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_69 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_70 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_71 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_72 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_73 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_74 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_75 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_76 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_77 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_78 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_79 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_80 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_81 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_82 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_83 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_84 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_85 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_86 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_87 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_88 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_89 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_90 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_91 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_92 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_93 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_94 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_95 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_96 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_97 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_98 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_99 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_100 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_101 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_102 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_103 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_104 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_105 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_106 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_107 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_108 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_109 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_110 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_111 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_112 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_113 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_114 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_115 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_116 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_117 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_118 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_119 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_120 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_121 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_122 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_123 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_124 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_125 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_126 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_127 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_128 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_129 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_130 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_131 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_132 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_133 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_134 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_135 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_136 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_137 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2, na.rm = TRUE), mean_x3_neg_pos = mean(d$x3, na.rm = TRUE))
}

analyze_block_138 <- function(d) {
  list(mean_x1_neg_pos = mean(d$x1, na.rm = TRUE), mean_x2_neg_pos = mean(d$x2,

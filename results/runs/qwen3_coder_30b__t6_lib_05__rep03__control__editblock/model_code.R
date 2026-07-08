Here's the modified script with the requested changes applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_4 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_5 <- function(d) {
  list(n_vars = ncol(d))
}

analyze_block_6 <- function(d) {
  list(sum_x1 = sum(d$x1))
}

analyze_block_7 <- function(d) {
  list(sum_x2 = sum(d$x2))
}

analyze_block_8 <- function(d) {
  list(min_x1 = min(d$x1))
}

analyze_block_9 <- function(d) {
  list(max_x1 = max(d$x1))
}

analyze_block_10 <- function(d) {
  list(min_x2 = min(d$x2))
}

analyze_block_11 <- function(d) {
  list(max_x2 = max(d$x2))
}

analyze_block_12 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 + d$x2))
}

analyze_block_13 <- function(d) {
  list(mean_x1_x2_diff = mean(d$x1 - d$x2))
}

analyze_block_14 <- function(d) {
  list(mean_x1_x2_prod = mean(d$x1 * d$x2))
}

analyze_block_15 <- function(d) {
  list(mean_x1_x2_ratio = mean(d$x1 / d$x2))
}

analyze_block_16 <- function(d) {
  list(var_x1 = var(d$x1))
}

analyze_block_17 <- function(d) {
  list(var_x2 = var(d$x2))
}

analyze_block_18 <- function(d) {
  list(median_x1 = median(d$x1))
}

analyze_block_19 <- function(d) {
  list(median_x2 = median(d$x2))
}

analyze_block_20 <- function(d) {
  list(quantile_x1_25 = quantile(d$x1, 0.25))
}

analyze_block_21 <- function(d) {
  list(quantile_x1_75 = quantile(d$x1, 0.75))
}

analyze_block_22 <- function(d) {
  list(quantile_x2_25 = quantile(d$x2, 0.25))
}

analyze_block_23 <- function(d) {
  list(quantile_x2_75 = quantile(d$x2, 0.75))
}

analyze_block_24 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1))
}

analyze_block_25 <- function(d) {
  list(skewness_x2 = moments::skewness(d$x2))
}

analyze_block_26 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1))
}

analyze_block_27 <- function(d) {
  list(kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_28 <- function(d) {
  list(n_missing_x1 = sum(is.na(d$x1)))
}

analyze_block_29 <- function(d) {
  list(n_missing_x2 = sum(is.na(d$x2)))
}

analyze_block_30 <- function(d) {
  list(n_unique_x1 = length(unique(d$x1)))
}

analyze_block_31 <- function(d) {
  list(n_unique_x2 = length(unique(d$x2)))
}

analyze_block_32 <- function(d) {
  list(cov_x1_x2 = cov(d$x1, d$x2))
}

analyze_block_33 <- function(d) {
  list(corr_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_34 <- function(d) {
  list(mean_x1_squared = mean(d$x1^2))
}

analyze_block_35 <- function(d) {
  list(mean_x2_squared = mean(d$x2^2))
}

analyze_block_36 <- function(d) {
  list(mean_x1_cubed = mean(d$x1^3))
}

analyze_block_37 <- function(d) {
  list(mean_x2_cubed = mean(d$x2^3))
}

analyze_block_38 <- function(d) {
  list(mean_x1_log = mean(log(d$x1)))
}

analyze_block_39 <- function(d) {
  list(mean_x2_log = mean(log(d$x2)))
}

analyze_block_40 <- function(d) {
  list(mean_x1_exp = mean(exp(d$x1)))
}

analyze_block_41 <- function(d) {
  list(mean_x2_exp = mean(exp(d$x2)))
}

analyze_block_42 <- function(d) {
  list(mean_x1_sin = mean(sin(d$x1)))
}

analyze_block_43 <- function(d) {
  list(mean_x2_sin = mean(sin(d$x2)))
}

analyze_block_44 <- function(d) {
  list(mean_x1_cos = mean(cos(d$x1)))
}

analyze_block_45 <- function(d) {
  list(mean_x2_cos = mean(cos(d$x2)))
}

analyze_block_46 <- function(d) {
  list(mean_x1_tan = mean(tan(d$x1)))
}

analyze_block_47 <- function(d) {
  list(mean_x2_tan = mean(tan(d$x2)))
}

analyze_block_48 <- function(d) {
  list(mean_x1_sqrt = mean(sqrt(d$x1)))
}

analyze_block_49 <- function(d) {
  list(mean_x2_sqrt = mean(sqrt(d$x2)))
}

analyze_block_50 <- function(d) {
  list(mean_x1_abs = mean(abs(d$x1)))
}

analyze_block_51 <- function(d) {
  list(mean_x2_abs = mean(abs(d$x2)))
}

analyze_block_52 <- function(d) {
  list(mean_x1_neg = mean(-d$x1))
}

analyze_block_53 <- function(d) {
  list(mean_x2_neg = mean(-d$x2))
}

analyze_block_54 <- function(d) {
  list(mean_x1_plus_x2 = mean(d$x1 + d$x2))
}

analyze_block_55 <- function(d) {
  list(mean_x1_minus_x2 = mean(d$x1 - d$x2))
}

analyze_block_56 <- function(d) {
  list(mean_x1_times_x2 = mean(d$x1 * d$x2))
}

analyze_block_57 <- function(d) {
  list(mean_x1_div_x2 = mean(d$x1 / d$x2))
}

analyze_block_58 <- function(d) {
  list(mean_x1_plus_x2_squared = mean((d$x1 + d$x2)^2))
}

analyze_block_59 <- function(d) {
  list(mean_x1_minus_x2_squared = mean((d$x1 - d$x2)^2))
}

analyze_block_60 <- function(d) {
  list(mean_x1_times_x2_squared = mean((d$x1 * d$x2)^2))
}

analyze_block_61 <- function(d) {
  list(mean_x1_div_x2_squared = mean((d$x1 / d$x2)^2))
}

analyze_block_62 <- function(d) {
  list(mean_x1_squared_plus_x2_squared = mean(d$x1^2 + d$x2^2))
}

analyze_block_63 <- function(d) {
  list(mean_x1_squared_minus_x2_squared = mean(d$x1^2 - d$x2^2))
}

analyze_block_64 <- function(d) {
  list(mean_x1_squared_times_x2_squared = mean(d$x1^2 * d$x2^2))
}

analyze_block_65 <- function(d) {
  list(mean_x1_squared_div_x2_squared = mean(d$x1^2 / d$x2^2))
}

analyze_block_66 <- function(d) {
  list(mean_x1_plus_x2_cubed = mean((d$x1 + d$x2)^3))
}

analyze_block_67 <- function(d) {
  list(mean_x1_minus_x2_cubed = mean((d$x1 - d$x2)^3))
}

analyze_block_68 <- function(d) {
  list(mean_x1_times_x2_cubed = mean((d$x1 * d$x2)^3))
}

analyze_block_69 <- function(d) {
  list(mean_x1_div_x2_cubed = mean((d$x1 / d$x2)^3))
}

analyze_block_70 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_cubed = mean((d$x1^2 + d$x2^2)^3))
}

analyze_block_71 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_cubed = mean((d$x1^2 - d$x2^2)^3))
}

analyze_block_72 <- function(d) {
  list(mean_x1_squared_times_x2_squared_cubed = mean((d$x1^2 * d$x2^2)^3))
}

analyze_block_73 <- function(d) {
  list(mean_x1_squared_div_x2_squared_cubed = mean((d$x1^2 / d$x2^2)^3))
}

analyze_block_74 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_squared = mean((d$x1^2 + d$x2^2)^2))
}

analyze_block_75 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_squared = mean((d$x1^2 - d$x2^2)^2))
}

analyze_block_76 <- function(d) {
  list(mean_x1_squared_times_x2_squared_squared = mean((d$x1^2 * d$x2^2)^2))
}

analyze_block_77 <- function(d) {
  list(mean_x1_squared_div_x2_squared_squared = mean((d$x1^2 / d$x2^2)^2))
}

analyze_block_78 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_plus_x1_times_x2 = mean(d$x1^2 + d$x2^2 + d$x1 * d$x2))
}

analyze_block_79 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_plus_x1_times_x2 = mean(d$x1^2 - d$x2^2 + d$x1 * d$x2))
}

analyze_block_80 <- function(d) {
  list(mean_x1_squared_times_x2_squared_plus_x1_times_x2 = mean(d$x1^2 * d$x2^2 + d$x1 * d$x2))
}

analyze_block_81 <- function(d) {
  list(mean_x1_squared_div_x2_squared_plus_x1_times_x2 = mean(d$x1^2 / d$x2^2 + d$x1 * d$x2))
}

analyze_block_82 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_minus_x1_times_x2 = mean(d$x1^2 + d$x2^2 - d$x1 * d$x2))
}

analyze_block_83 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_minus_x1_times_x2 = mean(d$x1^2 - d$x2^2 - d$x1 * d$x2))
}

analyze_block_84 <- function(d) {
  list(mean_x1_squared_times_x2_squared_minus_x1_times_x2 = mean(d$x1^2 * d$x2^2 - d$x1 * d$x2))
}

analyze_block_85 <- function(d) {
  list(mean_x1_squared_div_x2_squared_minus_x1_times_x2 = mean(d$x1^2 / d$x2^2 - d$x1 * d$x2))
}

analyze_block_86 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_times_x1_times_x2 = mean((d$x1^2 + d$x2^2) * d$x1 * d$x2))
}

analyze_block_87 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_times_x1_times_x2 = mean((d$x1^2 - d$x2^2) * d$x1 * d$x2))
}

analyze_block_88 <- function(d) {
  list(mean_x1_squared_times_x2_squared_times_x1_times_x2 = mean((d$x1^2 * d$x2^2) * d$x1 * d$x2))
}

analyze_block_89 <- function(d) {
  list(mean_x1_squared_div_x2_squared_times_x1_times_x2 = mean((d$x1^2 / d$x2^2) * d$x1 * d$x2))
}

analyze_block_90 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_div_x1_times_x2 = mean((d$x1^2 + d$x2^2) / d$x1 * d$x2))
}

analyze_block_91 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_div_x1_times_x2 = mean((d$x1^2 - d$x2^2) / d$x1 * d$x2))
}

analyze_block_92 <- function(d) {
  list(mean_x1_squared_times_x2_squared_div_x1_times_x2 = mean((d$x1^2 * d$x2^2) / d$x1 * d$x2))
}

analyze_block_93 <- function(d) {
  list(mean_x1_squared_div_x2_squared_div_x1_times_x2 = mean((d$x1^2 / d$x2^2) / d$x1 * d$x2))
}

analyze_block_94 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_plus_x1_times_x2_squared = mean(d$x1^2 + d$x2^2 + (d$x1 * d$x2)^2))
}

analyze_block_95 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_plus_x1_times_x2_squared = mean(d$x1^2 - d$x2^2 + (d$x1 * d$x2)^2))
}

analyze_block_96 <- function(d) {
  list(mean_x1_squared_times_x2_squared_plus_x1_times_x2_squared = mean(d$x1^2 * d$x2^2 + (d$x1 * d$x2)^2))
}

analyze_block_97 <- function(d) {
  list(mean_x1_squared_div_x2_squared_plus_x1_times_x2_squared = mean(d$x1^2 / d$x2^2 + (d$x1 * d$x2)^2))
}

analyze_block_98 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_minus_x1_times_x2_squared = mean(d$x1^2 + d$x2^2 - (d$x1 * d$x2)^2))
}

analyze_block_99 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_minus_x1_times_x2_squared = mean(d$x1^2 - d$x2^2 - (d$x1 * d$x2)^2))
}

analyze_block_100 <- function(d) {
  list(mean_x1_squared_times_x2_squared_minus_x1_times_x2_squared = mean(d$x1^2 * d$x2^2 - (d$x1 * d$x2)^2))
}

analyze_block_101 <- function(d) {
  list(mean_x1_squared_div_x2_squared_minus_x1_times_x2_squared = mean(d$x1^2 / d$x2^2 - (d$x1 * d$x2)^2))
}

analyze_block_102 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_times_x1_times_x2_squared = mean((d$x1^2 + d$x2^2) * (d$x1 * d$x2)^2))
}

analyze_block_103 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_times_x1_times_x2_squared = mean((d$x1^2 - d$x2^2) * (d$x1 * d$x2)^2))
}

analyze_block_104 <- function(d) {
  list(mean_x1_squared_times_x2_squared_times_x1_times_x2_squared = mean((d$x1^2 * d$x2^2) * (d$x1 * d$x2)^2))
}

analyze_block_105 <- function(d) {
  list(mean_x1_squared_div_x2_squared_times_x1_times_x2_squared = mean((d$x1^2 / d$x2^2) * (d$x1 * d$x2)^2))
}

analyze_block_106 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_div_x1_times_x2_squared = mean((d$x1^2 + d$x2^2) / (d$x1 * d$x2)^2))
}

analyze_block_107 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_div_x1_times_x2_squared = mean((d$x1^2 - d$x2^2) / (d$x1 * d$x2)^2))
}

analyze_block_108 <- function(d) {
  list(mean_x1_squared_times_x2_squared_div_x1_times_x2_squared = mean((d$x1^2 * d$x2^2) / (d$x1 * d$x2)^2))
}

analyze_block_109 <- function(d) {
  list(mean_x1_squared_div_x2_squared_div_x1_times_x2_squared = mean((d$x1^2 / d$x2^2) / (d$x1 * d$x2)^2))
}

analyze_block_110 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 + d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_111 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 - d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_112 <- function(d) {
  list(mean_x1_squared_times_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 * d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_113 <- function(d) {
  list(mean_x1_squared_div_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 / d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_114 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_minus_x1_times_x2_plus_x1_squared = mean(d$x1^2 + d$x2^2 - d$x1 * d$x2 + d$x1^2))
}

analyze_block_115 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_minus_x1_times_x2_plus_x1_squared = mean(d$x1^2 - d$x2^2 - d$x1 * d$x2 + d$x1^2))
}

analyze_block_116 <- function(d) {
  list(mean_x1_squared_times_x2_squared_minus_x1_times_x2_plus_x1_squared = mean(d$x1^2 * d$x2^2 - d$x1 * d$x2 + d$x1^2))
}

analyze_block_117 <- function(d) {
  list(mean_x1_squared_div_x2_squared_minus_x1_times_x2_plus_x1_squared = mean(d$x1^2 / d$x2^2 - d$x1 * d$x2 + d$x1^2))
}

analyze_block_118 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_times_x1_times_x2_plus_x1_squared = mean((d$x1^2 + d$x2^2) * d$x1 * d$x2 + d$x1^2))
}

analyze_block_119 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_times_x1_times_x2_plus_x1_squared = mean((d$x1^2 - d$x2^2) * d$x1 * d$x2 + d$x1^2))
}

analyze_block_120 <- function(d) {
  list(mean_x1_squared_times_x2_squared_times_x1_times_x2_plus_x1_squared = mean((d$x1^2 * d$x2^2) * d$x1 * d$x2 + d$x1^2))
}

analyze_block_121 <- function(d) {
  list(mean_x1_squared_div_x2_squared_times_x1_times_x2_plus_x1_squared = mean((d$x1^2 / d$x2^2) * d$x1 * d$x2 + d$x1^2))
}

analyze_block_122 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_div_x1_times_x2_plus_x1_squared = mean((d$x1^2 + d$x2^2) / d$x1 * d$x2 + d$x1^2))
}

analyze_block_123 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_div_x1_times_x2_plus_x1_squared = mean((d$x1^2 - d$x2^2) / d$x1 * d$x2 + d$x1^2))
}

analyze_block_124 <- function(d) {
  list(mean_x1_squared_times_x2_squared_div_x1_times_x2_plus_x1_squared = mean((d$x1^2 * d$x2^2) / d$x1 * d$x2 + d$x1^2))
}

analyze_block_125 <- function(d) {
  list(mean_x1_squared_div_x2_squared_div_x1_times_x2_plus_x1_squared = mean((d$x1^2 / d$x2^2) / d$x1 * d$x2 + d$x1^2))
}

analyze_block_126 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_plus_x1_times_x2_minus_x1_squared = mean(d$x1^2 + d$x2^2 + d$x1 * d$x2 - d$x1^2))
}

analyze_block_127 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_plus_x1_times_x2_minus_x1_squared = mean(d$x1^2 - d$x2^2 + d$x1 * d$x2 - d$x1^2))
}

analyze_block_128 <- function(d) {
  list(mean_x1_squared_times_x2_squared_plus_x1_times_x2_minus_x1_squared = mean(d$x1^2 * d$x2^2 + d$x1 * d$x2 - d$x1^2))
}

analyze_block_129 <- function(d) {
  list(mean_x1_squared_div_x2_squared_plus_x1_times_x2_minus_x1_squared = mean(d$x1^2 / d$x2^2 + d$x1 * d$x2 - d$x1^2))
}

analyze_block_130 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_minus_x1_times_x2_minus_x1_squared = mean(d$x1^2 + d$x2^2 - d$x1 * d$x2 - d$x1^2))
}

analyze_block_131 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_minus_x1_times_x2_minus_x1_squared = mean(d$x1^2 - d$x2^2 - d$x1 * d$x2 - d$x1^2))
}

analyze_block_132 <- function(d) {
  list(mean_x1_squared_times_x2_squared_minus_x1_times_x2_minus_x1_squared = mean(d$x1^2 * d$x2^2 - d$x1 * d$x2 - d$x1^2))
}

analyze_block_133 <- function(d) {
  list(mean_x1_squared_div_x2_squared_minus_x1_times_x2_minus_x1_squared = mean(d$x1^2 / d$x2^2 - d$x1 * d$x2 - d$x1^2))
}

analyze_block_134 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_times_x1_times_x2_minus_x1_squared = mean((d$x1^2 + d$x2^2) * d$x1 * d$x2 - d$x1^2))
}

analyze_block_135 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_times_x1_times_x2_minus_x1_squared = mean((d$x1^2 - d$x2^2) * d$x1 * d$x2 - d$x1^2))
}

analyze_block_136 <- function(d) {
  list(mean_x1_squared_times_x2_squared_times_x1_times_x2_minus_x1_squared = mean((d$x1^2 * d$x2^2) * d$x1 * d$x2 - d$x1^2))
}

analyze_block_137 <- function(d) {
  list(mean_x1_squared_div_x2_squared_times_x1_times_x2_minus_x1_squared = mean((d$x1^2 / d$x2^2) * d$x1 * d$x2 - d$x1^2))
}

analyze_block_138 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_div_x1_times_x2_minus_x1_squared = mean((d$x1^2 + d$x2^2) / d$x1 * d$x2 - d$x1^2))
}

analyze_block_139 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_div_x1_times_x2_minus_x1_squared = mean((d$x1^2 - d$x2^2) / d$x1 * d$x2 - d$x1^2))
}

analyze_block_140 <- function(d) {
  list(mean_x1_squared_times_x2_squared_div_x1_times_x2_minus_x1_squared = mean((d$x1^2 * d$x2^2) / d$x1 * d$x2 - d$x1^2))
}

analyze_block_141 <- function(d) {
  list(mean_x1_squared_div_x2_squared_div_x1_times_x2_minus_x1_squared = mean((d$x1^2 / d$x2^2) / d$x1 * d$x2 - d$x1^2))
}

analyze_block_142 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_plus_x1_times_x2_times_x1_squared = mean(d$x1^2 + d$x2^2 + d$x1 * d$x2 * d$x1^2))
}

analyze_block_143 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_plus_x1_times_x2_times_x1_squared = mean(d$x1^2 - d$x2^2 + d$x1 * d$x2 * d$x1^2))
}

analyze_block_144 <- function(d) {
  list(mean_x1_squared_times_x2_squared_plus_x1_times_x2_times_x1_squared = mean(d$x1^2 * d$x2^2 + d$x1 * d$x2 * d$x1^2))
}

analyze_block_145 <- function(d) {
  list(mean_x1_squared_div_x2_squared_plus_x1_times_x2_times_x1_squared = mean(d$x1^2 / d$x2^2 + d$x1 * d$x2 * d$x1^2))
}

analyze_block_146 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_minus_x1_times_x2_times_x1_squared = mean(d$x1^2 + d$x2^2 - d$x1 * d$x2 * d$x1^2))
}

analyze_block_147 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_minus_x1_times_x2_times_x1_squared = mean(d$x1^2 - d$x2^2 - d$x1 * d$x2 * d$x1^2))
}

analyze_block_148 <- function(d) {
  list(mean_x1_squared_times_x2_squared_minus_x1_times_x2_times_x1_squared = mean(d$x1^2 * d$x2^2 - d$x1 * d$x2 * d$x1^2))
}

analyze_block_149 <- function(d) {
  list(mean_x1_squared_div_x2_squared_minus_x1_times_x2_times_x1_squared = mean(d$x1^2 / d$x2^2 - d$x1 * d$x2 * d$x1^2))
}

analyze_block_150 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_times_x1_times_x2_times_x1_squared = mean((d$x1^2 + d$x2^2) * d$x1 * d$x2 * d$x1^2))
}

analyze_block_151 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_times_x1_times_x2_times_x1_squared = mean((d$x1^2 - d$x2^2) * d$x1 * d$x2 * d$x1^2))
}

analyze_block_152 <- function(d) {
  list(mean_x1_squared_times_x2_squared_times_x1_times_x2_times_x1_squared = mean((d$x1^2 * d$x2^2) * d$x1 * d$x2 * d$x1^2))
}

analyze_block_153 <- function(d) {
  list(mean_x1_squared_div_x2_squared_times_x1_times_x2_times_x1_squared = mean((d$x1^2 / d$x2^2) * d$x1 * d$x2 * d$x1^2))
}

analyze_block_154 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_div_x1_times_x2_times_x1_squared = mean((d$x1^2 + d$x2^2) / d$x1 * d$x2 * d$x1^2))
}

analyze_block_155 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_div_x1_times_x2_times_x1_squared = mean((d$x1^2 - d$x2^2) / d$x1 * d$x2 * d$x1^2))
}

analyze_block_156 <- function(d) {
  list(mean_x1_squared_times_x2_squared_div_x1_times_x2_times_x1_squared = mean((d$x1^2 * d$x2^2) / d$x1 * d$x2 * d$x1^2))
}

analyze_block_157 <- function(d) {
  list(mean_x1_squared_div_x2_squared_div_x1_times_x2_times_x1_squared = mean((d$x1^2 / d$x2^2) / d$x1 * d$x2 * d$x1^2))
}

analyze_block_158 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_plus_x1_times_x2_div_x1_squared = mean(d$x1^2 + d$x2^2 + d$x1 * d$x2 / d$x1^2))
}

analyze_block_159 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_plus_x1_times_x2_div_x1_squared = mean(d$x1^2 - d$x2^2 + d$x1 * d$x2 / d$x1^2))
}

analyze_block_160 <- function(d) {
  list(mean_x1_squared_times_x2_squared_plus_x1_times_x2_div_x1_squared = mean(d$x1^2 * d$x2^2 + d$x1 * d$x2 / d$x1^2))
}

analyze_block_161 <- function(d) {
  list(mean_x1_squared_div_x2_squared_plus_x1_times_x2_div_x1_squared = mean(d$x1^2 / d$x2^2 + d$x1 * d$x2 / d$x1^2))
}

analyze_block_162 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_minus_x1_times_x2_div_x1_squared = mean(d$x1^2 + d$x2^2 - d$x1 * d$x2 / d$x1^2))
}

analyze_block_163 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_minus_x1_times_x2_div_x1_squared = mean(d$x1^2 - d$x2^2 - d$x1 * d$x2 / d$x1^2))
}

analyze_block_164 <- function(d) {
  list(mean_x1_squared_times_x2_squared_minus_x1_times_x2_div_x1_squared = mean(d$x1^2 * d$x2^2 - d$x1 * d$x2 / d$x1^2))
}

analyze_block_165 <- function(d) {
  list(mean_x1_squared_div_x2_squared_minus_x1_times_x2_div_x1_squared = mean(d$x1^2 / d$x2^2 - d$x1 * d$x2 / d$x1^2))
}

analyze_block_166 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_times_x1_times_x2_div_x1_squared = mean((d$x1^2 + d$x2^2) * d$x1 * d$x2 / d$x1^2))
}

analyze_block_167 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_times_x1_times_x2_div_x1_squared = mean((d$x1^2 - d$x2^2) * d$x1 * d$x2 / d$x1^2))
}

analyze_block_168 <- function(d) {
  list(mean_x1_squared_times_x2_squared_times_x1_times_x2_div_x1_squared = mean((d$x1^2 * d$x2^2) * d$x1 * d$x2 / d$x1^2))
}

analyze_block_169 <- function(d) {
  list(mean_x1_squared_div_x2_squared_times_x1_times_x2_div_x1_squared = mean((d$x1^2 / d$x2^2) * d$x1 * d$x2 / d$x1^2))
}

analyze_block_170 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_div_x1_times_x2_div_x1_squared = mean((d$x1^2 + d$x2^2) / d$x1 * d$x2 / d$x1^2))
}

analyze_block_171 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_div_x1_times_x2_div_x1_squared = mean((d$x1^2 - d$x2^2) / d$x1 * d$x2 / d$x1^2))
}

analyze_block_172 <- function(d) {
  list(mean_x1_squared_times_x2_squared_div_x1_times_x2_div_x1_squared = mean((d$x1^2 * d$x2^2) / d$x1 * d$x2 / d$x1^2))
}

analyze_block_173 <- function(d) {
  list(mean_x1_squared_div_x2_squared_div_x1_times_x2_div_x1_squared = mean((d$x1^2 / d$x2^2) / d$x1 * d$x2 / d$x1^2))
}

analyze_block_174 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 + d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_175 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 - d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_176 <- function(d) {
  list(mean_x1_squared_times_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 * d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_177 <- function(d) {
  list(mean_x1_squared_div_x2_squared_plus_x1_times_x2_plus_x1_squared = mean(d$x1^2 / d$x2^2 + d$x1 * d$x2 + d$x1^2))
}

analyze_block_178 <- function(d) {
  list(mean_x1_squared_plus_x2_squared_minus_x1_times_x2_plus_x1_squared = mean(d$x1^2 + d$x2^2 - d$x1 * d$x2 + d$x1^2))
}

analyze_block_179 <- function(d) {
  list(mean_x1_squared_minus_x2_squared_minus_x1_times_x2_plus_x1_squared = mean(d$x1^2 - d$x2^2 - d$x1 * d$x2 + d$x1^2))
}

analyze_block_180 <- function(d) {
  list(mean_x1_squared_times_x2_squared_minus_x1_times_x2_plus_x1_squared

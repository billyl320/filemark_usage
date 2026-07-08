I'll make the requested changes to the script. Here are the modifications:

```r
# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_4 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_5 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_6 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_7 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_8 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_9 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_10 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_11 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_12 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_13 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_14 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_15 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_16 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_17 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_18 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_19 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_20 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_21 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_22 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_23 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_24 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_25 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_26 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_27 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_28 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_29 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_30 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_31 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_32 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_33 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_34 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_35 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_36 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_37 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_38 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_39 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_40 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_41 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_42 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_43 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_44 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_45 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_46 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_47 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_48 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_49 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_50 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_51 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_52 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_53 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_54 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_55 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_56 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_57 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_58 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_59 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_60 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_61 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_62 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_63 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_64 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_65 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_66 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_67 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_68 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_69 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_70 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_71 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_72 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_73 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_74 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_75 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_76 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_77 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_78 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_79 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_80 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_81 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_82 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_83 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_84 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_85 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_86 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_87 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_88 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_89 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_90 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_91 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_92 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_93 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_94 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_95 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_96 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_97 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_98 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_99 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_100 <- function(d) {
  # Linear regression of y on x1 and x2
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}

# ---- analysis blocks with changes ----
analyze_block_101 <- function(d) {
  # Linear regression of y on x1 and x2 (changed to include both variables)
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}

analyze_block_102 <- function(d) {
  # Standardized regression coefficients
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(std_coef_x1 = coef(model)[2], std_coef_x2 = coef(model)[3])
}

analyze_block_103 <- function(d) {
  # R-squared of the model
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r_squared = summary(model)$r.squared)
}

analyze_block_104 <- function(d) {
  # F-statistic of the model
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(f_statistic = summary(model)$fstatistic[1])
}

analyze_block_105 <- function(d) {
  # Residual standard error
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(residual_se = summary(model)$sigma)
}

analyze_block_106 <- function(d) {
  # Correlation between residuals and x1
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(residual_x1_cor = cor(residuals(model), d$x1))
}

analyze_block_107 <- function(d) {
  # Correlation between residuals and x2
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(residual_x2_cor = cor(residuals(model), d$x2))
}

analyze_block_108 <- function(d) {
  # Mean of residuals
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(mean_residual = mean(residuals(model)))
}

analyze_block_109 <- function(d) {
  # Variance of residuals
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(var_residual = var(residuals(model)))
}

analyze_block_110 <- function(d) {
  # Skewness of residuals
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(skewness_residual = moments::skewness(residuals(model)))
}

# ---- changes to specific blocks ----
analyze_block_111 <- function(d) {
  # Standardized x1 (changed to standardize x1)
  standardized_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_standardized_x1 = mean(standardized_x1))
}

analyze_block_112 <- function(d) {
  # Standardized x2 (changed to standardize x2)
  standardized_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(mean_standardized_x2 = mean(standardized_x2))
}

analyze_block_113 <- function(d) {
  # Correlation between standardized x1 and x2
  standardized_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  standardized_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(correlation_standardized = cor(standardized_x1, standardized_x2))
}

analyze_block_114 <- function(d) {
  # Mean of standardized residuals
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  standardized_residuals <- residuals(model) / sd(residuals(model))
  list(mean_standardized_residual = mean(standardized_residuals))
}

analyze_block_115 <- function(d) {
  # Variance of standardized residuals
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  standardized_residuals <- residuals(model) / sd(residuals(model))
  list(var_standardized_residual = var(standardized_residuals))
}

analyze_block_116 <- function(d) {
  # Skewness of standardized residuals
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  standardized_residuals <- residuals(model) / sd(residuals(model))
  list(skewness_standardized_residual = moments::skewness(standardized_residuals))
}

analyze_block_117 <- function(d) {
  # Correlation between y and x1
  list(cor_y_x1 = cor(d$y, d$x1))
}

analyze_block_118 <- function(d) {
  # Correlation between y and x2
  list(cor_y_x2 = cor(d$y, d$x2))
}

analyze_block_119 <- function(d) {
  # Correlation between y and (x1 + x2)
  list(cor_y_sum = cor(d$y, d$x1 + d$x2))
}

analyze_block_120 <- function(d) {
  # Correlation between y and (x1 * x2)
  list(cor_y_product = cor(d$y, d$x1 * d$x2))
}

# ---- Additional analysis blocks ----
analyze_block_121 <- function(d) {
  # Mean of y
  list(mean_y = mean(d$y))
}

analyze_block_122 <- function(d) {
  # Standard deviation of y
  list(sd_y = sd(d$y))
}

analyze_block_123 <- function(d) {
  # Variance of y
  list(var_y = var(d$y))
}

analyze_block_124 <- function(d) {
  # Skewness of y
  list(skewness_y = moments::skewness(d$y))
}

analyze_block_125 <- function(d) {
  # Kurtosis of y
  list(kurtosis_y = moments::kurtosis(d$y))
}

analyze_block_126 <- function(d) {
  # Mean of x1
  list(mean_x1 = mean(d$x1))
}

analyze_block_127 <- function(d) {
  # Standard deviation of x1
  list(sd_x1 = sd(d$x1))
}

analyze_block_128 <- function(d) {
  # Variance of x1
  list(var_x1 = var(d$x1))
}

analyze_block_129 <- function(d) {
  # Skewness of x1
  list(skewness_x1 = moments::skewness(d$x1))
}

analyze_block_130 <- function(d) {
  # Kurtosis of x1
  list(kurtosis_x1 = moments::kurtosis(d$x1))
}

analyze_block_131 <- function(d) {
  # Mean of x2
  list(mean_x2 = mean(d$x2))
}

analyze_block_132 <- function(d) {
  # Standard deviation of x2
  list(sd_x2 = sd(d$x2))
}

analyze_block_133 <- function(d) {
  # Variance of x2
  list(var_x2 = var(d$x2))
}

analyze_block_134 <- function(d) {
  # Skewness of x2
  list(skewness_x2 = moments::skewness(d$x2))
}

analyze_block_135 <- function(d) {
  # Kurtosis of x2
  list(kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_136 <- function(d) {
  # Correlation between y and x1 (repeated for emphasis)
  list(cor_y_x1 = cor(d$y, d$x1))
}

analyze_block_137 <- function(d) {
  # Correlation between y and x2 (repeated for emphasis)
  list(cor_y_x2 = cor(d$y, d$x2))
}

analyze_block_138 <- function(d) {
  # Correlation between x1 and x2
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_139 <- function(d) {
  # Mean of (x1 + x2)
  list(mean_sum = mean(d$x1 + d$x2))
}

analyze_block_140 <- function(d) {
  # Mean of (x1 * x2)
  list(mean_product = mean(d$x1 * d$x2))
}

analyze_block_141 <- function(d) {
  # Mean of (x1 - x2)
  list(mean_difference = mean(d$x1 - d$x2))
}

analyze_block_142 <- function(d) {
  # Mean of (x1 / x2)
  list(mean_ratio = mean(d$x1 / d$x2))
}

analyze_block_143 <- function(d) {
  # Standard deviation of (x1 + x2)
  list(sd_sum = sd(d$x1 + d$x2))
}

analyze_block_144 <- function(d) {
  # Standard deviation of (x1 * x2)
  list(sd_product = sd(d$x1 * d$x2))
}

analyze_block_145 <- function(d) {
  # Standard deviation of (x1 - x2)
  list(sd_difference = sd(d$x1 - d$x2))
}

analyze_block_146 <- function(d) {
  # Standard deviation of (x1 / x2)
  list(sd_ratio = sd(d$x1 / d$x2))
}

analyze_block_147 <- function(d) {
  # Variance of (x1 + x2)
  list(var_sum = var(d$x1 + d$x2))
}

analyze_block_148 <- function(d) {
  # Variance of (x1 * x2)
  list(var_product = var(d$x1 * d$x2))
}

analyze_block_149 <- function(d) {
  # Variance of (x1 - x2)
  list(var_difference = var(d$x1 - d$x2))
}

analyze_block_150 <- function(d) {
  # Variance of (x1 / x2)
  list(var_ratio = var(d$x1 / d$x2))
}

analyze_block_151 <- function(d) {
  # Skewness of (x1 + x2)
  list(skewness_sum = moments::skewness(d$x1 + d$x2))
}

analyze_block_152 <- function(d) {
  # Skewness of (x1 * x2)
  list(skewness_product = moments::skewness(d$x1 * d$x2))
}

analyze_block_153 <- function(d) {
  # Skewness of (x1 - x2)
  list(skewness_difference = moments::skewness(d$x1 - d$x2))
}

analyze_block_154 <- function(d) {
  # Skewness of (x1 / x2)
  list(skewness_ratio = moments::skewness(d$x1 / d$x2))
}

analyze_block_155 <- function(d) {
  # Kurtosis of (x1 + x2)
  list(kurtosis_sum = moments::kurtosis(d$x1 + d$x2))
}

analyze_block_156 <- function(d) {
  # Kurtosis of (x1 * x2)
  list(kurtosis_product = moments::kurtosis(d$x1 * d$x2))
}

analyze_block_157 <- function(d) {
  # Kurtosis of (x1 - x2)
  list(kurtosis_difference = moments::kurtosis(d$x1 - d$x2))
}

analyze_block_158 <- function(d) {
  # Kurtosis of (x1 / x2)
  list(kurtosis_ratio = moments::kurtosis(d$x1 / d$x2))
}

analyze_block_159 <- function(d) {
  # Mean of (y + x1)
  list(mean_y_x1 = mean(d$y + d$x1))
}

analyze_block_160 <- function(d) {
  # Mean of (y + x2)
  list(mean_y_x2 = mean(d$y + d$x2))
}

analyze_block_161 <- function(d) {
  # Mean of (y * x1)
  list(mean_y_x1_product = mean(d$y * d$x1))
}

analyze_block_162 <- function(d) {
  # Mean of (y * x2)
  list(mean_y_x2_product = mean(d$y * d$x2))
}

analyze_block_163 <- function(d) {
  # Mean of (y - x1)
  list(mean_y_x1_difference = mean(d$y - d$x1))
}

analyze_block_164 <- function(d) {
  # Mean of (y - x2)
  list(mean_y_x2_difference = mean(d$y - d$x2))
}

analyze_block_165 <- function(d) {
  # Mean of (y / x1)
  list(mean_y_x1_ratio = mean(d$y / d$x1))
}

analyze_block_166 <- function(d) {
  # Mean of (y / x2)
  list(mean_y_x2_ratio = mean(d$y / d$x2))
}

analyze_block_167 <- function(d) {
  # Standard deviation of (y + x1)
  list(sd_y_x1 = sd(d$y + d$x1))
}

analyze_block_168 <- function(d) {
  # Standard deviation of (y + x2)
  list(sd_y_x2 = sd(d$y + d$x2))
}

analyze_block_169 <- function(d) {
  # Standard deviation of (y * x1)
  list(sd_y_x1_product = sd(d$y * d$x1))
}

analyze_block_170 <- function(d) {
  # Standard deviation of (y * x2)
  list(sd_y_x2_product = sd(d$y * d$x2))
}

analyze_block_171 <- function(d) {
  # Standard deviation of (y - x1)
  list(sd_y_x1_difference = sd(d$y - d$x1))
}

analyze_block_172 <- function(d) {
  # Standard deviation of (y - x2)
  list(sd_y_x2_difference = sd(d$y - d$x2))
}

analyze_block_173 <- function(d) {
  # Standard deviation of (y / x1)
  list(sd_y_x1_ratio = sd(d$y / d$x1))
}

analyze_block_174 <- function(d) {
  # Standard deviation of (y / x2)
  list(sd_y_x2_ratio = sd(d$y / d$x2))
}

analyze_block_175 <- function(d) {
  # Variance of (y + x1)
  list(var_y_x1 = var(d$y + d$x1))
}

analyze_block_176 <- function(d) {
  # Variance of (y + x2)
  list(var_y_x2 = var(d$y + d$x2))
}

analyze_block_177 <- function(d) {
  # Variance of (y * x1)
  list(var_y_x1_product = var(d$y * d$x1))
}

analyze_block_178 <- function(d) {
  # Variance of (y * x2)
  list(var_y_x2_product = var(d$y * d$x2))
}

analyze_block_179 <- function(d) {
  # Variance of (y - x1)
  list(var_y_x1_difference = var(d$y - d$x1))
}

analyze_block_180 <- function(d) {
  # Variance of (y - x2)
  list(var_y_x2_difference = var(d$y - d$x2))
}

analyze_block_181 <- function(d) {
  # Variance of (y / x1)
  list(var_y_x1_ratio = var(d$y / d$x1))
}

analyze_block_182 <- function(d) {
  # Variance of (y / x2)
  list(var_y_x2_ratio = var(d$y / d$x2))
}

analyze_block_183 <- function(d) {
  # Skewness of (y + x1)
  list(skewness_y_x1 = moments::skewness(d$y + d$x1))
}

analyze_block_184 <- function(d) {
  # Skewness of (y + x2)
  list(skewness_y_x2 = moments::skewness(d$y + d$x2))
}

analyze_block_185 <- function(d) {
  # Skewness of (y * x1)
  list(skewness_y_x1_product = moments::skewness(d$y * d$x1))
}

analyze_block_186 <- function(d) {
  # Skewness of (y * x2)
  list(skewness_y_x2_product = moments::skewness(d$y * d$x2))
}

analyze_block_187 <- function(d) {
  # Skewness of (y - x1)
  list(skewness_y_x1_difference = moments::skewness(d$y - d$x1))
}

analyze_block_188 <- function(d) {
  # Skewness of (y - x2)
  list(skewness_y_x2_difference = moments::skewness(d$y - d$x2))
}

analyze_block_189 <- function(d) {
  # Skewness of (y / x1)
  list(skewness_y_x1_ratio = moments::skewness(d$y / d$x1))
}

analyze_block_190 <- function(d) {
  # Skewness of (y / x2)
  list(skewness_y_x2_ratio = moments::skewness(d$y / d$x2))
}

analyze_block_191 <- function(d) {
  # Kurtosis of (y + x1)
  list(kurtosis_y_x1 = moments::kurtosis(d$y + d$x1))
}

analyze_block_192 <- function(d) {
  # Kurtosis of (y + x2)
  list(kurtosis_y_x2 = moments::kurtosis(d$y + d$x2))
}

analyze_block_193 <- function(d) {
  # Kurtosis of (y * x1)
  list(kurtosis_y_x1_product = moments::kurtosis(d$y * d$x1))
}

analyze_block_194 <- function(d) {
  # Kurtosis of (y * x2)
  list(kurtosis_y_x2_product = moments::kurtosis(d$y * d$x2))
}

analyze_block_195 <- function(d) {
  # Kurtosis of (y - x1)
  list(kurtosis_y_x1_difference = moments::kurtosis(d$y - d$x1))
}

analyze_block_196 <- function(d) {
  # Kurtosis of (y - x2)
  list(kurtosis_y_x2_difference = moments::kurtosis(d$y - d$x2))
}

analyze_block_197 <- function(d) {
  # Kurtosis of (y / x1)
  list(kurtosis_y_x1_ratio = moments::kurtosis(d$y / d$x1))
}

analyze_block_198 <- function(d) {
  # Kurtosis of (y / x2)
  list(kurtosis_y_x2_ratio = moments::kurtosis(d$y / d$x2))
}

analyze_block_199 <- function(d) {
  # Correlation between (y + x1) and (y + x2)
  list(cor_y_x1_y_x2 = cor(d$y + d$x1, d$y + d$x2))
}

analyze_block_200 <- function(d) {
  # Correlation between (y * x1) and (y * x2)
  list(cor_y_x1_y_x2_product = cor(d$y * d$x1, d$y * d$x2))
}

analyze_block_201 <- function(d) {
  # Correlation between (y - x1) and (y - x2)
  list(cor_y_x1_y_x2_difference = cor(d$y - d$x1, d$y - d$x2))
}

analyze_block_202 <- function(d) {
  # Correlation between (y / x1) and (y / x2)
  list(cor_y_x1_y_x2_ratio = cor(d$y / d$x1, d$y / d$x2))
}

analyze_block_203 <- function(d) {
  # Correlation between (x1 + x2) and (y + x1)
  list(cor_x1_x2_y_x1 = cor(d$x1 + d$x2, d$y + d$x1))
}

analyze_block_204 <- function(d) {
  # Correlation between (x1 * x2) and (y * x1)
  list(cor_x1_x2_y_x1_product = cor(d$x1 * d$x2, d$y * d$x1))
}

analyze_block_205 <- function(d) {
  # Correlation between (x1 - x2) and (y - x1)
  list(cor_x1_x2_y_x1_difference = cor(d$x1 - d$x2, d$y - d$x1))
}

analyze_block_206 <- function(d) {
  # Correlation between (x1 / x2) and (y / x1)
  list(cor_x1_x2_y_x1_ratio = cor(d$x1 / d$x2, d$y / d$x1))
}

analyze_block_207 <- function(d) {
  # Correlation between (y + x1) and (x1 + x2)
  list(cor_y_x1_x1_x2 = cor(d$y + d$x1, d$x1 + d$x2))
}

analyze_block_208 <- function(d) {
  # Correlation between (y * x1) and (x1 * x2)
  list(cor_y_x1_x1_x2_product = cor(d$y * d$x1, d$x1 * d$x2))
}

analyze_block_209 <- function(d) {
  # Correlation between (y - x1) and (x1 - x2)
  list(cor_y_x1_x1_x2_difference = cor(d$y - d$x1, d$x1 - d$x2))
}

analyze_block_210 <- function(d) {
  # Correlation between (y / x1) and (x1 / x2)
  list(cor_y_x1_x1_x2_ratio

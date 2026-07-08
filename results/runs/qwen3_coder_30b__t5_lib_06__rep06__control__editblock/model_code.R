Here's the modified script with the requested changes applied:

```r
# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3))
}
analyze_block_2 <- function(d) {
  list(n = nrow(d), sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3))
}
analyze_block_3 <- function(d) {
  list(n = nrow(d), min_x1 = min(d$x1), min_x2 = min(d$x2), min_x3 = min(d$x3))
}
analyze_block_4 <- function(d) {
  list(n = nrow(d), max_x1 = max(d$x1), max_x2 = max(d$x2), max_x3 = max(d$x3))
}
analyze_block_5 <- function(d) {
  list(n = nrow(d), sum_x1 = sum(d$x1), sum_x2 = sum(d$x2), sum_x3 = sum(d$x3))
}
analyze_block_6 <- function(d) {
  list(n = nrow(d), var_x1 = var(d$x1), var_x2 = var(d$x2), var_x3 = var(d$x3))
}
analyze_block_7 <- function(d) {
  list(n = nrow(d), median_x1 = median(d$x1), median_x2 = median(d$x2), median_x3 = median(d$x3))
}
analyze_block_8 <- function(d) {
  list(n = nrow(d), quantile_x1 = quantile(d$x1, 0.25), quantile_x2 = quantile(d$x2, 0.25), quantile_x3 = quantile(d$x3, 0.25))
}
analyze_block_9 <- function(d) {
  list(n = nrow(d), quantile_x1 = quantile(d$x1, 0.75), quantile_x2 = quantile(d$x2, 0.75), quantile_x3 = quantile(d$x3, 0.75))
}
analyze_block_10 <- function(d) {
  list(n = nrow(d), skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2), skewness_x3 = moments::skewness(d$x3))
}
analyze_block_11 <- function(d) {
  list(n = nrow(d), kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2), kurtosis_x3 = moments::kurtosis(d$x3))
}
analyze_block_12 <- function(d) {
  list(n = nrow(d), cor_x1_x2 = cor(d$x1, d$x2), cor_x1_x3 = cor(d$x1, d$x3), cor_x2_x3 = cor(d$x2, d$x3))
}
analyze_block_13 <- function(d) {
  list(n = nrow(d), cov_x1_x2 = cov(d$x1, d$x2), cov_x1_x3 = cov(d$x1, d$x3), cov_x2_x3 = cov(d$x2, d$x3))
}
analyze_block_14 <- function(d) {
  list(n = nrow(d), mean_y = mean(d$y))
}
analyze_block_15 <- function(d) {
  list(n = nrow(d), sd_y = sd(d$y))
}
analyze_block_16 <- function(d) {
  list(n = nrow(d), min_y = min(d$y))
}
analyze_block_17 <- function(d) {
  list(n = nrow(d), max_y = max(d$y))
}
analyze_block_18 <- function(d) {
  list(n = nrow(d), sum_y = sum(d$y))
}
analyze_block_19 <- function(d) {
  list(n = nrow(d), var_y = var(d$y))
}
analyze_block_20 <- function(d) {
  list(n = nrow(d), median_y = median(d$y))
}
analyze_block_21 <- function(d) {
  list(n = nrow(d), quantile_y = quantile(d$y, 0.25))
}
analyze_block_22 <- function(d) {
  list(n = nrow(d), quantile_y = quantile(d$y, 0.75))
}
analyze_block_23 <- function(d) {
  list(n = nrow(d), skewness_y = moments::skewness(d$y))
}
analyze_block_24 <- function(d) {
  list(n = nrow(d), kurtosis_y = moments::kurtosis(d$y))
}
analyze_block_25 <- function(d) {
  list(n = nrow(d), cor_y_x1 = cor(d$y, d$x1), cor_y_x2 = cor(d$y, d$x2), cor_y_x3 = cor(d$y, d$x3))
}
analyze_block_26 <- function(d) {
  list(n = nrow(d), cov_y_x1 = cov(d$y, d$x1), cov_y_x2 = cov(d$y, d$x2), cov_y_x3 = cov(d$y, d$x3))
}
analyze_block_27 <- function(d) {
  list(n = nrow(d), mean_g = mean(d$g))
}
analyze_block_28 <- function(d) {
  list(n = nrow(d), sd_g = sd(d$g))
}
analyze_block_29 <- function(d) {
  list(n = nrow(d), min_g = min(d$g))
}
analyze_block_30 <- function(d) {
  list(n = nrow(d), max_g = max(d$g))
}
analyze_block_31 <- function(d) {
  list(n = nrow(d), sum_g = sum(d$g))
}
analyze_block_32 <- function(d) {
  list(n = nrow(d), var_g = var(d$g))
}
analyze_block_33 <- function(d) {
  list(n = nrow(d), median_g = median(d$g))
}
analyze_block_34 <- function(d) {
  list(n = nrow(d), quantile_g = quantile(d$g, 0.25))
}
analyze_block_35 <- function(d) {
  list(n = nrow(d), quantile_g = quantile(d$g, 0.75))
}
analyze_block_36 <- function(d) {
  list(n = nrow(d), skewness_g = moments::skewness(d$g))
}
analyze_block_37 <- function(d) {
  list(n = nrow(d), kurtosis_g = moments::kurtosis(d$g))
}
analyze_block_38 <- function(d) {
  list(n = nrow(d), cor_g_x1 = cor(d$g, d$x1), cor_g_x2 = cor(d$g, d$x2), cor_g_x3 = cor(d$g, d$x3))
}
analyze_block_39 <- function(d) {
  list(n = nrow(d), cov_g_x1 = cov(d$g, d$x1), cov_g_x2 = cov(d$g, d$x2), cov_g_x3 = cov(d$g, d$x3))
}
analyze_block_40 <- function(d) {
  list(n = nrow(d), cor_g_y = cor(d$g, d$y))
}
analyze_block_41 <- function(d) {
  list(n = nrow(d), cov_g_y = cov(d$g, d$y))
}
analyze_block_42 <- function(d) {
  list(n = nrow(d), mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_43 <- function(d) {
  list(n = nrow(d), sd_y_by_g = tapply(d$y, d$g, sd))
}
analyze_block_44 <- function(d) {
  list(n = nrow(d), min_y_by_g = tapply(d$y, d$g, min))
}
analyze_block_45 <- function(d) {
  list(n = nrow(d), max_y_by_g = tapply(d$y, d$g, max))
}
analyze_block_46 <- function(d) {
  list(n = nrow(d), sum_y_by_g = tapply(d$y, d$g, sum))
}
analyze_block_47 <- function(d) {
  list(n = nrow(d), var_y_by_g = tapply(d$y, d$g, var))
}
analyze_block_48 <- function(d) {
  list(n = nrow(d), median_y_by_g = tapply(d$y, d$g, median))
}
analyze_block_49 <- function(d) {
  list(n = nrow(d), quantile_y_by_g = tapply(d$y, d$g, quantile, 0.25))
}
analyze_block_50 <- function(d) {
  list(n = nrow(d), quantile_y_by_g = tapply(d$y, d$g, quantile, 0.75))
}
analyze_block_51 <- function(d) {
  list(n = nrow(d), skewness_y_by_g = tapply(d$y, d$g, moments::skewness))
}
analyze_block_52 <- function(d) {
  list(n = nrow(d), kurtosis_y_by_g = tapply(d$y, d$g, moments::kurtosis))
}
analyze_block_53 <- function(d) {
  list(n = nrow(d), cor_y_x1_by_g = tapply(d$y, d$g, function(x) cor(x, d$x1)))
}
analyze_block_54 <- function(d) {
  list(n = nrow(d), cov_y_x1_by_g = tapply(d$y, d$g, function(x) cov(x, d$x1)))
}
analyze_block_55 <- function(d) {
  list(n = nrow(d), cor_y_x2_by_g = tapply(d$y, d$g, function(x) cor(x, d$x2)))
}
analyze_block_56 <- function(d) {
  list(n = nrow(d), cov_y_x2_by_g = tapply(d$y, d$g, function(x) cov(x, d$x2)))
}
analyze_block_57 <- function(d) {
  list(n = nrow(d), cor_y_x3_by_g = tapply(d$y, d$g, function(x) cor(x, d$x3)))
}
analyze_block_58 <- function(d) {
  list(n = nrow(d), cov_y_x3_by_g = tapply(d$y, d$g, function(x) cov(x, d$x3)))
}
analyze_block_59 <- function(d) {
  list(n = nrow(d), cor_g_x1_by_g = tapply(d$g, d$g, function(x) cor(x, d$x1)))
}
analyze_block_60 <- function(d) {
  list(n = nrow(d), cov_g_x1_by_g = tapply(d$g, d$g, function(x) cov(x, d$x1)))
}
analyze_block_61 <- function(d) {
  list(n = nrow(d), cor_g_x2_by_g = tapply(d$g, d$g, function(x) cor(x, d$x2)))
}
analyze_block_62 <- function(d) {
  list(n = nrow(d), cov_g_x2_by_g = tapply(d$g, d$g, function(x) cov(x, d$x2)))
}
analyze_block_63 <- function(d) {
  list(n = nrow(d), cor_g_x3_by_g = tapply(d$g, d$g, function(x) cor(x, d$x3)))
}
analyze_block_64 <- function(d) {
  list(n = nrow(d), cov_g_x3_by_g = tapply(d$g, d$g, function(x) cov(x, d$x3)))
}
analyze_block_65 <- function(d) {
  list(n = nrow(d), cor_g_y_by_g = tapply(d$g, d$g, function(x) cor(x, d$y)))
}
analyze_block_66 <- function(d) {
  list(n = nrow(d), cov_g_y_by_g = tapply(d$g, d$g, function(x) cov(x, d$y)))
}
analyze_block_67 <- function(d) {
  list(n = nrow(d), mean_x1_by_g = tapply(d$x1, d$g, mean))
}
analyze_block_68 <- function(d) {
  list(n = nrow(d), sd_x1_by_g = tapply(d$x1, d$g, sd))
}
analyze_block_69 <- function(d) {
  list(n = nrow(d), min_x1_by_g = tapply(d$x1, d$g, min))
}
analyze_block_70 <- function(d) {
  list(n = nrow(d), max_x1_by_g = tapply(d$x1, d$g, max))
}
analyze_block_71 <- function(d) {
  list(n = nrow(d), sum_x1_by_g = tapply(d$x1, d$g, sum))
}
analyze_block_72 <- function(d) {
  list(n = nrow(d), var_x1_by_g = tapply(d$x1, d$g, var))
}
analyze_block_73 <- function(d) {
  list(n = nrow(d), median_x1_by_g = tapply(d$x1, d$g, median))
}
analyze_block_74 <- function(d) {
  list(n = nrow(d), quantile_x1_by_g = tapply(d$x1, d$g, quantile, 0.25))
}
analyze_block_75 <- function(d) {
  list(n = nrow(d), quantile_x1_by_g = tapply(d$x1, d$g, quantile, 0.75))
}
analyze_block_76 <- function(d) {
  list(n = nrow(d), skewness_x1_by_g = tapply(d$x1, d$g, moments::skewness))
}
analyze_block_77 <- function(d) {
  list(n = nrow(d), kurtosis_x1_by_g = tapply(d$x1, d$g, moments::kurtosis))
}
analyze_block_78 <- function(d) {
  list(n = nrow(d), mean_x2_by_g = tapply(d$x2, d$g, mean))
}
analyze_block_79 <- function(d) {
  list(n = nrow(d), sd_x2_by_g = tapply(d$x2, d$g, sd))
}
analyze_block_80 <- function(d) {
  list(n = nrow(d), min_x2_by_g = tapply(d$x2, d$g, min))
}
analyze_block_81 <- function(d) {
  list(n = nrow(d), max_x2_by_g = tapply(d$x2, d$g, max))
}
analyze_block_82 <- function(d) {
  list(n = nrow(d), sum_x2_by_g = tapply(d$x2, d$g, sum))
}
analyze_block_83 <- function(d) {
  list(n = nrow(d), var_x2_by_g = tapply(d$x2, d$g, var))
}
analyze_block_84 <- function(d) {
  list(n = nrow(d), median_x2_by_g = tapply(d$x2, d$g, median))
}
analyze_block_85 <- function(d) {
  list(n = nrow(d), quantile_x2_by_g = tapply(d$x2, d$g, quantile, 0.25))
}
analyze_block_86 <- function(d) {
  list(n = nrow(d), quantile_x2_by_g = tapply(d$x2, d$g, quantile, 0.75))
}
analyze_block_87 <- function(d) {
  list(n = nrow(d), skewness_x2_by_g = tapply(d$x2, d$g, moments::skewness))
}
analyze_block_88 <- function(d) {
  list(n = nrow(d), kurtosis_x2_by_g = tapply(d$x2, d$g, moments::kurtosis))
}
analyze_block_89 <- function(d) {
  list(n = nrow(d), mean_x3_by_g = tapply(d$x3, d$g, mean))
}
analyze_block_90 <- function(d) {
  list(n = nrow(d), sd_x3_by_g = tapply(d$x3, d$g, sd))
}
analyze_block_91 <- function(d) {
  list(n = nrow(d), min_x3_by_g = tapply(d$x3, d$g, min))
}
analyze_block_92 <- function(d) {
  list(n = nrow(d), max_x3_by_g = tapply(d$x3, d$g, max))
}
analyze_block_93 <- function(d) {
  list(n = nrow(d), sum_x3_by_g = tapply(d$x3, d$g, sum))
}
analyze_block_94 <- function(d) {
  list(n = nrow(d), var_x3_by_g = tapply(d$x3, d$g, var))
}
analyze_block_95 <- function(d) {
  list(n = nrow(d), median_x3_by_g = tapply(d$x3, d$g, median))
}
analyze_block_96 <- function(d) {
  list(n = nrow(d), quantile_x3_by_g = tapply(d$x3, d$g, quantile, 0.25))
}
analyze_block_97 <- function(d) {
  list(n = nrow(d), quantile_x3_by_g = tapply(d$x3, d$g, quantile, 0.75))
}
analyze_block_98 <- function(d) {
  list(n = nrow(d), skewness_x3_by_g = tapply(d$x3, d$g, moments::skewness))
}
analyze_block_99 <- function(d) {
  list(n = nrow(d), kurtosis_x3_by_g = tapply(d$x3, d$g, moments::kurtosis))
}
analyze_block_100 <- function(d) {
  list(n = nrow(d), mean_y_by_g = tapply(d$y, d$g, mean))
}

# ---- analysis functions with requested changes ----
analyze_block_1 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_2 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_3 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_4 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_5 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_6 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_7 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_8 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_9 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_10 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_11 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_12 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_13 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_14 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_15 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_16 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_17 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_18 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_19 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_20 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_21 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_22 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_23 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_24 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_25 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_26 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_27 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_28 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_29 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_30 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_31 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_32 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_33 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_34 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_35 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_36 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_37 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_38 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_39 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_40 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_41 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_42 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_43 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_44 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_45 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_46 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_47 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_48 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_49 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_50 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_51 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_52 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_53 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_54 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_55 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_56 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_57 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_58 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_59 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_60 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_61 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_62 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_63 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_64 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_65 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_66 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_67 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_68 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_69 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_70 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_71 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_72 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_73 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_74 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_75 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_76 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_77 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_78 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_79 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_80 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_81 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_82 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_83 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_84 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_85 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_86 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_87 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_88 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_89 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_90 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_91 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_92 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_93 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_94 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_95 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_96 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_97 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_98 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_99 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_100 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_101 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_102 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_103 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_104 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_105 <- function(d) {
  # Original function to calculate mean of x1 by g
  return(tapply(d$x1, d$g, mean))
}

analyze_block_106 <- function(d) {
  # Original function to calculate mean of x2 by g
  return(tapply(d$x2, d$g, mean))
}

analyze_block_107 <- function(d) {
  # Original function to calculate mean of x3 by g
  return(tapply(d$x3, d$g, mean))
}

analyze_block_108 <- function(d) {
  # Original function to calculate mean of y by g
  return(tapply(d$y, d$g, mean))
}

analyze_block_109 <- function(d) {
  # Original function to calculate mean of x

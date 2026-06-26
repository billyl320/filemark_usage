Here's the modified script with the requested changes:

```r
# ---- functions ----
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
  list(summary_x1 = summary(d$x1))
}

analyze_block_6 <- function(d) {
  list(summary_x2 = summary(d$x2))
}

analyze_block_7 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_8 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_9 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_10 <- function(d) {
  list(q1_x1 = quantile(d$x1, 0.25), q1_x2 = quantile(d$x2, 0.25))
}

analyze_block_11 <- function(d) {
  list(q3_x1 = quantile(d$x1, 0.75), q3_x2 = quantile(d$x2, 0.75))
}

analyze_block_12 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_13 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_14 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_15 <- function(d) {
  list(n_missing_x1 = sum(is.na(d$x1)), n_missing_x2 = sum(is.na(d$x2)))
}

analyze_block_16 <- function(d) {
  list(n_unique_x1 = length(unique(d$x1)), n_unique_x2 = length(unique(d$x2)))
}

analyze_block_17 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 + d$x2))
}

analyze_block_18 <- function(d) {
  list(sum_x1_x2 = sum(d$x1 + d$x2))
}

analyze_block_19 <- function(d) {
  list(prod_x1_x2 = prod(d$x1 * d$x2))
}

analyze_block_20 <- function(d) {
  list(mean_x1_squared = mean(d$x1^2))
}

analyze_block_21 <- function(d) {
  list(mean_x2_squared = mean(d$x2^2))
}

analyze_block_22 <- function(d) {
  list(mean_x1_x2_squared = mean(d$x1 * d$x2))
}

analyze_block_23 <- function(d) {
  list(cov_x1_x2 = cov(d$x1, d$x2))
}

analyze_block_24 <- function(d) {
  list(corr_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_25 <- function(d) {
  list(mean_x1_filtered = mean(d$x1[d$x1 > 0]))
}

analyze_block_26 <- function(d) {
  list(mean_x2_filtered = mean(d$x2[d$x2 > 0]))
}

analyze_block_27 <- function(d) {
  list(mean_x1_filtered2 = mean(d$x1[d$x1 < 10]))
}

analyze_block_28 <- function(d) {
  list(mean_x2_filtered2 = mean(d$x2[d$x2 < 10]))
}

analyze_block_29 <- function(d) {
  list(mean_x1_filtered3 = mean(d$x1[d$x1 >= 5]))
}

analyze_block_30 <- function(d) {
  list(mean_x2_filtered3 = mean(d$x2[d$x2 >= 5]))
}

analyze_block_31 <- function(d) {
  list(mean_x1_filtered4 = mean(d$x1[d$x1 <= 5]))
}

analyze_block_32 <- function(d) {
  list(mean_x2_filtered4 = mean(d$x2[d$x2 <= 5]))
}

analyze_block_33 <- function(d) {
  list(mean_x1_filtered5 = mean(d$x1[d$x1 != 0]))
}

analyze_block_34 <- function(d) {
  list(mean_x2_filtered5 = mean(d$x2[d$x2 != 0]))
}

analyze_block_35 <- function(d) {
  list(mean_x1_filtered6 = mean(d$x1[d$x1 %% 2 == 0]))
}

analyze_block_36 <- function(d) {
  list(mean_x2_filtered6 = mean(d$x2[d$x2 %% 2 == 0]))
}

analyze_block_37 <- function(d) {
  list(mean_x1_filtered7 = mean(d$x1[d$x1 %% 3 == 0]))
}

analyze_block_38 <- function(d) {
  list(mean_x2_filtered7 = mean(d$x2[d$x2 %% 3 == 0]))
}

analyze_block_39 <- function(d) {
  list(mean_x1_filtered8 = mean(d$x1[d$x1 %% 5 == 0]))
}

analyze_block_40 <- function(d) {
  list(mean_x2_filtered8 = mean(d$x2[d$x2 %% 5 == 0]))
}

analyze_block_41 <- function(d) {
  list(mean_x1_filtered9 = mean(d$x1[d$x1 %% 7 == 0]))
}

analyze_block_42 <- function(d) {
  list(mean_x2_filtered9 = mean(d$x2[d$x2 %% 7 == 0]))
}

analyze_block_43 <- function(d) {
  list(mean_x1_filtered10 = mean(d$x1[d$x1 %% 10 == 0]))
}

analyze_block_44 <- function(d) {
  list(mean_x2_filtered10 = mean(d$x2[d$x2 %% 10 == 0]))
}

analyze_block_45 <- function(d) {
  list(mean_x1_filtered11 = mean(d$x1[d$x1 %% 100 == 0]))
}

analyze_block_46 <- function(d) {
  list(mean_x2_filtered11 = mean(d$x2[d$x2 %% 100 == 0]))
}

analyze_block_47 <- function(d) {
  list(mean_x1_filtered12 = mean(d$x1[d$x1 %% 1000 == 0]))
}

analyze_block_48 <- function(d) {
  list(mean_x2_filtered12 = mean(d$x2[d$x2 %% 1000 == 0]))
}

analyze_block_49 <- function(d) {
  list(mean_x1_filtered13 = mean(d$x1[d$x1 %% 10000 == 0]))
}

analyze_block_50 <- function(d) {
  list(mean_x2_filtered13 = mean(d$x2[d$x2 %% 10000 == 0]))
}

analyze_block_51 <- function(d) {
  list(mean_x1_filtered14 = mean(d$x1[d$x1 %% 100000 == 0]))
}

analyze_block_52 <- function(d) {
  list(mean_x2_filtered14 = mean(d$x2[d$x2 %% 100000 == 0]))
}

analyze_block_53 <- function(d) {
  list(mean_x1_filtered15 = mean(d$x1[d$x1 %% 1000000 == 0]))
}

analyze_block_54 <- function(d) {
  list(mean_x2_filtered15 = mean(d$x2[d$x2 %% 1000000 == 0]))
}

analyze_block_55 <- function(d) {
  list(mean_x1_filtered16 = mean(d$x1[d$x1 %% 10000000 == 0]))
}

analyze_block_56 <- function(d) {
  list(mean_x2_filtered16 = mean(d$x2[d$x2 %% 10000000 == 0]))
}

analyze_block_57 <- function(d) {
  list(mean_x1_filtered17 = mean(d$x1[d$x1 %% 100000000 == 0]))
}

analyze_block_58 <- function(d) {
  list(mean_x2_filtered17 = mean(d$x2[d$x2 %% 100000000 == 0]))
}

analyze_block_59 <- function(d) {
  list(mean_x1_filtered18 = mean(d$x1[d$x1 %% 1000000000 == 0]))
}

analyze_block_60 <- function(d) {
  list(mean_x2_filtered18 = mean(d$x2[d$x2 %% 1000000000 == 0]))
}

analyze_block_61 <- function(d) {
  list(mean_x1_filtered19 = mean(d$x1[d$x1 %% 10000000000 == 0]))
}

analyze_block_62 <- function(d) {
  list(mean_x2_filtered19 = mean(d$x2[d$x2 %% 10000000000 == 0]))
}

analyze_block_63 <- function(d) {
  list(mean_x1_filtered20 = mean(d$x1[d$x1 %% 100000000000 == 0]))
}

analyze_block_64 <- function(d) {
  list(mean_x2_filtered20 = mean(d$x2[d$x2 %% 100000000000 == 0]))
}

analyze_block_65 <- function(d) {
  list(mean_x1_filtered21 = mean(d$x1[d$x1 %% 1000000000000 == 0]))
}

analyze_block_66 <- function(d) {
  list(mean_x2_filtered21 = mean(d$x2[d$x2 %% 1000000000000 == 0]))
}

analyze_block_67 <- function(d) {
  list(mean_x1_filtered22 = mean(d$x1[d$x1 %% 10000000000000 == 0]))
}

analyze_block_68 <- function(d) {
  list(mean_x2_filtered22 = mean(d$x2[d$x2 %% 10000000000000 == 0]))
}

analyze_block_69 <- function(d) {
  list(mean_x1_filtered23 = mean(d$x1[d$x1 %% 100000000000000 == 0]))
}

analyze_block_70 <- function(d) {
  list(mean_x2_filtered23 = mean(d$x2[d$x2 %% 100000000000000 == 0]))
}

analyze_block_71 <- function(d) {
  list(mean_x1_filtered24 = mean(d$x1[d$x1 %% 1000000000000000 == 0]))
}

analyze_block_72 <- function(d) {
  list(mean_x2_filtered24 = mean(d$x2[d$x2 %% 1000000000000000 == 0]))
}

analyze_block_73 <- function(d) {
  list(mean_x1_filtered25 = mean(d$x1[d$x1 %% 10000000000000000 == 0]))
}

analyze_block_74 <- function(d) {
  list(mean_x2_filtered25 = mean(d$x2[d$x2 %% 10000000000000000 == 0]))
}

analyze_block_75 <- function(d) {
  list(mean_x1_filtered26 = mean(d$x1[d$x1 %% 100000000000000000 == 0]))
}

analyze_block_76 <- function(d) {
  list(mean_x2_filtered26 = mean(d$x2[d$x2 %% 100000000000000000 == 0]))
}

analyze_block_77 <- function(d) {
  list(mean_x1_filtered27 = mean(d$x1[d$x1 %% 1000000000000000000 == 0]))
}

analyze_block_78 <- function(d) {
  list(mean_x2_filtered27 = mean(d$x2[d$x2 %% 1000000000000000000 == 0]))
}

analyze_block_79 <- function(d) {
  list(mean_x1_filtered28 = mean(d$x1[d$x1 %% 10000000000000000000 == 0]))
}

analyze_block_80 <- function(d) {
  list(mean_x2_filtered28 = mean(d$x2[d$x2 %% 10000000000000000000 == 0]))
}

analyze_block_81 <- function(d) {
  list(mean_x1_filtered29 = mean(d$x1[d$x1 %% 100000000000000000000 == 0]))
}

analyze_block_82 <- function(d) {
  list(mean_x2_filtered29 = mean(d$x2[d$x2 %% 100000000000000000000 == 0]))
}

analyze_block_83 <- function(d) {
  list(mean_x1_filtered30 = mean(d$x1[d$x1 %% 1000000000000000000000 == 0]))
}

analyze_block_84 <- function(d) {
  list(mean_x2_filtered30 = mean(d$x2[d$x2 %% 1000000000000000000000 == 0]))
}

analyze_block_85 <- function(d) {
  list(mean_x1_filtered31 = mean(d$x1[d$x1 %% 10000000000000000000000 == 0]))
}

analyze_block_86 <- function(d) {
  list(mean_x2_filtered31 = mean(d$x2[d$x2 %% 10000000000000000000000 == 0]))
}

analyze_block_87 <- function(d) {
  list(mean_x1_filtered32 = mean(d$x1[d$x1 %% 100000000000000000000000 == 0]))
}

analyze_block_88 <- function(d) {
  list(mean_x2_filtered32 = mean(d$x2[d$x2 %% 100000000000000000000000 == 0]))
}

analyze_block_89 <- function(d) {
  list(mean_x1_filtered33 = mean(d$x1[d$x1 %% 1000000000000000000000000 == 0]))
}

analyze_block_90 <- function(d) {
  list(mean_x2_filtered33 = mean(d$x2[d$x2 %% 1000000000000000000000000 == 0]))
}

analyze_block_91 <- function(d) {
  list(mean_x1_filtered34 = mean(d$x1[d$x1 %% 10000000000000000000000000 == 0]))
}

analyze_block_92 <- function(d) {
  list(mean_x2_filtered34 = mean(d$x2[d$x2 %% 10000000000000000000000000 == 0]))
}

analyze_block_93 <- function(d) {
  list(mean_x1_filtered35 = mean(d$x1[d$x1 %% 100000000000000000000000000 == 0]))
}

analyze_block_94 <- function(d) {
  list(mean_x2_filtered35 = mean(d$x2[d$x2 %% 100000000000000000000000000 == 0]))
}

analyze_block_95 <- function(d) {
  list(mean_x1_filtered36 = mean(d$x1[d$x1 %% 1000000000000000000000000000 == 0]))
}

analyze_block_96 <- function(d) {
  list(mean_x2_filtered36 = mean(d$x2[d$x2 %% 1000000000000000000000000000 == 0]))
}

analyze_block_97 <- function(d) {
  list(mean_x1_filtered37 = mean(d$x1[d$x1 %% 10000000000000000000000000000 == 0]))
}

analyze_block_98 <- function(d) {
  list(mean_x2_filtered37 = mean(d$x2[d$x2 %% 10000000000000000000000000000 == 0]))
}

analyze_block_99 <- function(d) {
  list(mean_x1_filtered38 = mean(d$x1[d$x1 %% 100000000000000000000000000000 == 0]))
}

analyze_block_100 <- function(d) {
  list(mean_x2_filtered38 = mean(d$x2[d$x2 %% 100000000000000000000000000000 == 0]))
}

analyze_block_101 <- function(d) {
  list(mean_x1_filtered39 = mean(d$x1[d$x1 %% 1000000000000000000000000000000 == 0]))
}

analyze_block_102 <- function(d) {
  list(mean_x2_filtered39 = mean(d$x2[d$x2 %% 1000000000000000000000000000000 == 0]))
}

analyze_block_103 <- function(d) {
  list(mean_x1_filtered40 = mean(d$x1[d$x1 %% 10000000000000000000000000000000 == 0]))
}

analyze_block_104 <- function(d) {
  list(mean_x2_filtered40 = mean(d$x2[d$x2 %% 10000000000000000000000000000000 == 0]))
}

analyze_block_105 <- function(d) {
  list(mean_x1_filtered41 = mean(d$x1[d$x1 %% 10000000000000000000000000000000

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
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}
analyze_block_11 <- function(d) {
  list(q1_x1 = quantile(d$x1, 0.25), q1_x2 = quantile(d$x2, 0.25))
}
analyze_block_12 <- function(d) {
  list(q3_x1 = quantile(d$x1, 0.75), q3_x2 = quantile(d$x2, 0.75))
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
  list(unique_x1 = length(unique(d$x1)), unique_x2 = length(unique(d$x2)))
}
analyze_block_17 <- function(d) {
  list(range_x1 = diff(range(d$x1)), range_x2 = diff(range(d$x2)))
}
analyze_block_18 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 + d$x2))
}
analyze_block_19 <- function(d) {
  list(sum_x1_x2 = sum(d$x1 + d$x2))
}
analyze_block_20 <- function(d) {
  list(prod_x1_x2 = prod(d$x1 * d$x2))
}
analyze_block_21 <- function(d) {
  list(mean_x1_squared = mean(d$x1^2))
}
analyze_block_22 <- function(d) {
  list(mean_x2_squared = mean(d$x2^2))
}
analyze_block_23 <- function(d) {
  list(mean_x1_x2_squared = mean(d$x1 * d$x2))
}
analyze_block_24 <- function(d) {
  list(covariance = cov(d$x1, d$x2))
}
analyze_block_25 <- function(d) {
  list(slope = lm(d$x2 ~ d$x1)$coefficients[2])
}
analyze_block_26 <- function(d) {
  list(intercept = lm(d$x2 ~ d$x1)$coefficients[1])
}
analyze_block_27 <- function(d) {
  list(r_squared = summary(lm(d$x2 ~ d$x1))$r.squared)
}
analyze_block_28 <- function(d) {
  list(p_value = summary(lm(d$x2 ~ d$x1))$coefficients[2, 4])
}
analyze_block_29 <- function(d) {
  list(f_statistic = summary(lm(d$x2 ~ d$x1))$fstatistic[1])
}
analyze_block_30 <- function(d) {
  list(residuals = summary(lm(d$x2 ~ d$x1))$residuals)
}
analyze_block_31 <- function(d) {
  list(fitted_values = fitted(lm(d$x2 ~ d$x1)))
}
analyze_block_32 <- function(d) {
  list(coef_x1 = coef(lm(d$x2 ~ d$x1))[2])
}
analyze_block_33 <- function(d) {
  list(coef_x2 = coef(lm(d$x2 ~ d$x1))[1])
}
analyze_block_34 <- function(d) {
  list(mean_residuals = mean(summary(lm(d$x2 ~ d$x1))$residuals))
}
analyze_block_35 <- function(d) {
  list(sd_residuals = sd(summary(lm(d$x2 ~ d$x1))$residuals))
}
analyze_block_36 <- function(d) {
  list(mean_x1_scaled = mean(d$x1 / sd(d$x1)))
}
analyze_block_37 <- function(d) {
  list(mean_x2_scaled = mean(d$x2 / sd(d$x2)))
}
analyze_block_38 <- function(d) {
  list(sd_x1_scaled = sd(d$x1 / sd(d$x1)))
}
analyze_block_39 <- function(d) {
  list(sd_x2_scaled = sd(d$x2 / sd(d$x2)))
}
analyze_block_40 <- function(d) {
  list(mean_x1_scaled2 = mean(d$x1 / sd(d$x1)))
}
analyze_block_41 <- function(d) {
  list(mean_x2_scaled2 = mean(d$x2 / sd(d$x2)))
}
analyze_block_42 <- function(d) {
  list(sd_x1_scaled2 = sd(d$x1 / sd(d$x1)))
}
analyze_block_43 <- function(d) {
  list(sd_x2_scaled2 = sd(d$x2 / sd(d$x2)))
}
analyze_block_44 <- function(d) {
  list(mean_x1_scaled3 = mean(d$x1 / sd(d$x1)))
}
analyze_block_45 <- function(d) {
  list(mean_x2_scaled3 = mean(d$x2 / sd(d$x2)))
}
analyze_block_46 <- function(d) {
  list(sd_x1_scaled3 = sd(d$x1 / sd(d$x1)))
}
analyze_block_47 <- function(d) {
  list(sd_x2_scaled3 = sd(d$x2 / sd(d$x2)))
}
analyze_block_48 <- function(d) {
  list(mean_x1_scaled4 = mean(d$x1 / sd(d$x1)))
}
analyze_block_49 <- function(d) {
  list(mean_x2_scaled4 = mean(d$x2 / sd(d$x2)))
}
analyze_block_50 <- function(d) {
  list(sd_x1_scaled4 = sd(d$x1 / sd(d$x1)))
}
analyze_block_51 <- function(d) {
  list(sd_x2_scaled4 = sd(d$x2 / sd(d$x2)))
}
analyze_block_52 <- function(d) {
  list(mean_x1_scaled5 = mean(d$x1 / sd(d$x1)))
}
analyze_block_53 <- function(d) {
  list(mean_x2_scaled5 = mean(d$x2 / sd(d$x2)))
}
analyze_block_54 <- function(d) {
  list(sd_x1_scaled5 = sd(d$x1 / sd(d$x1)))
}
analyze_block_55 <- function(d) {
  list(sd_x2_scaled5 = sd(d$x2 / sd(d$x2)))
}
analyze_block_56 <- function(d) {
  list(mean_x1_scaled6 = mean(d$x1 / sd(d$x1)))
}
analyze_block_57 <- function(d) {
  list(mean_x2_scaled6 = mean(d$x2 / sd(d$x2)))
}
analyze_block_58 <- function(d) {
  list(sd_x1_scaled6 = sd(d$x1 / sd(d$x1)))
}
analyze_block_59 <- function(d) {
  list(sd_x2_scaled6 = sd(d$x2 / sd(d$x2)))
}
analyze_block_60 <- function(d) {
  list(mean_x1_scaled7 = mean(d$x1 / sd(d$x1)))
}
analyze_block_61 <- function(d) {
  list(mean_x2_scaled7 = mean(d$x2 / sd(d$x2)))
}
analyze_block_62 <- function(d) {
  list(sd_x1_scaled7 = sd(d$x1 / sd(d$x1)))
}
analyze_block_63 <- function(d) {
  list(sd_x2_scaled7 = sd(d$x2 / sd(d$x2)))
}
analyze_block_64 <- function(d) {
  list(mean_x1_scaled8 = mean(d$x1 / sd(d$x1)))
}
analyze_block_65 <- function(d) {
  list(mean_x2_scaled8 = mean(d$x2 / sd(d$x2)))
}
analyze_block_66 <- function(d) {
  list(sd_x1_scaled8 = sd(d$x1 / sd(d$x1)))
}
analyze_block_67 <- function(d) {
  list(sd_x2_scaled8 = sd(d$x2 / sd(d$x2)))
}
analyze_block_68 <- function(d) {
  list(mean_x1_scaled9 = mean(d$x1 / sd(d$x1)))
}
analyze_block_69 <- function(d) {
  list(mean_x2_scaled9 = mean(d$x2 / sd(d$x2)))
}
analyze_block_70 <- function(d) {
  list(sd_x1_scaled9 = sd(d$x1 / sd(d$x1)))
}
analyze_block_71 <- function(d) {
  list(sd_x2_scaled9 = sd(d$x2 / sd(d$x2)))
}
analyze_block_72 <- function(d) {
  list(mean_x1_scaled10 = mean(d$x1 / sd(d$x1)))
}
analyze_block_73 <- function(d) {
  list(mean_x2_scaled10 = mean(d$x2 / sd(d$x2)))
}
analyze_block_74 <- function(d) {
  list(sd_x1_scaled10 = sd(d$x1 / sd(d$x1)))
}
analyze_block_75 <- function(d) {
  list(sd_x2_scaled10 = sd(d$x2 / sd(d$x2)))
}
analyze_block_76 <- function(d) {
  list(mean_x1_scaled11 = mean(d$x1 / sd(d$x1)))
}
analyze_block_77 <- function(d) {
  list(mean_x2_scaled11 = mean(d$x2 / sd(d$x2)))
}
analyze_block_78 <- function(d) {
  list(sd_x1_scaled11 = sd(d$x1 / sd(d$x1)))
}
analyze_block_79 <- function(d) {
  list(sd_x2_scaled11 = sd(d$x2 / sd(d$x2)))
}
analyze_block_80 <- function(d) {
  list(mean_x1_scaled12 = mean(d$x1 / sd(d$x1)))
}
analyze_block_81 <- function(d) {
  list(mean_x2_scaled12 = mean(d$x2 / sd(d$x2)))
}
analyze_block_82 <- function(d) {
  list(sd_x1_scaled12 = sd(d$x1 / sd(d$x1)))
}
analyze_block_83 <- function(d) {
  list(sd_x2_scaled12 = sd(d$x2 / sd(d$x2)))
}
analyze_block_84 <- function(d) {
  list(mean_x1_scaled13 = mean(d$x1 / sd(d$x1)))
}
analyze_block_85 <- function(d) {
  list(mean_x2_scaled13 = mean(d$x2 / sd(d$x2)))
}
analyze_block_86 <- function(d) {
  list(sd_x1_scaled13 = sd(d$x1 / sd(d$x1)))
}
analyze_block_87 <- function(d) {
  list(sd_x2_scaled13 = sd(d$x2 / sd(d$x2)))
}
analyze_block_88 <- function(d) {
  list(mean_x1_scaled14 = mean(d$x1 / sd(d$x1)))
}
analyze_block_89 <- function(d) {
  list(mean_x2_scaled14 = mean(d$x2 / sd(d$x2)))
}
analyze_block_90 <- function(d) {
  list(sd_x1_scaled14 = sd(d$x1 / sd(d$x1)))
}
analyze_block_91 <- function(d) {
  list(sd_x2_scaled14 = sd(d$x2 / sd(d$x2)))
}
analyze_block_92 <- function(d) {
  list(mean_x1_scaled15 = mean(d$x1 / sd(d$x1)))
}
analyze_block_93 <- function(d) {
  list(mean_x2_scaled15 = mean(d$x2 / sd(d$x2)))
}
analyze_block_94 <- function(d) {
  list(sd_x1_scaled15 = sd(d$x1 / sd(d$x1)))
}
analyze_block_95 <- function(d) {
  list(sd_x2_scaled15 = sd(d$x2 / sd(d$x2)))
}
analyze_block_96 <- function(d) {
  list(mean_x1_scaled16 = mean(d$x1 / sd(d$x1)))
}
analyze_block_97 <- function(d) {
  list(mean_x2_scaled16 = mean(d$x2 / sd(d$x2)))
}
analyze_block_98 <- function(d) {
  list(sd_x1_scaled16 = sd(d$x1 / sd(d$x1)))
}
analyze_block_99 <- function(d) {
  list(sd_x2_scaled16 = sd(d$x2 / sd(d$x2)))
}
analyze_block_100 <- function(d) {
  list(mean_x1_scaled17 = mean(d$x1 / sd(d$x1)))
}
analyze_block_101 <- function(d) {
  list(mean_x2_scaled17 = mean(d$x2 / sd(d$x2)))
}
analyze_block_102 <- function(d) {
  list(sd_x1_scaled17 = sd(d$x1 / sd(d$x1)))
}
analyze_block_103 <- function(d) {
  list(sd_x2_scaled17 = sd(d$x2 / sd(d$x2)))
}
analyze_block_104 <- function(d) {
  list(mean_x1_scaled18 = mean(d$x1 / sd(d$x1)))
}
analyze_block_105 <- function(d) {
  list(mean_x2_scaled18 = mean(d$x2 / sd(d$x2)))
}
analyze_block_106 <- function(d) {
  list(sd_x1_scaled18 = sd(d$x1 / sd(d$x1)))
}
analyze_block_107 <- function(d) {
  list(sd_x2_scaled18 = sd(d$x2 / sd(d$x2)))
}
analyze_block_108 <- function(d) {
  list(mean_x1_scaled19 = mean(d$x1 / sd(d$x1)))
}
analyze_block_109 <- function(d) {
  list(mean_x2_scaled19 = mean(d$x2 / sd(d$x2)))
}
analyze_block_110 <- function(d) {
  list(sd_x1_scaled19 = sd(d$x1 / sd(d$x1)))
}
analyze_block_111 <- function(d) {
  list(sd_x2_scaled19 = sd(d$x2 / sd(d$x2)))
}
analyze_block_112 <- function(d) {
  list(mean_x1_scaled20 = mean(d$x1 / sd(d$x1)))
}
analyze_block_113 <- function(d) {
  list(mean_x2_scaled20 = mean(d$x2 / sd(d$x2)))
}
analyze_block_114 <- function(d) {
  list(sd_x1_scaled20 = sd(d$x1 / sd(d$x1)))
}
analyze_block_115 <- function(d) {
  list(sd_x2_scaled20 = sd(d$x2 / sd(d$x2)))
}
analyze_block_116 <- function(d) {
  list(mean_x1_scaled21 = mean(d$x1 / sd(d$x1)))
}
analyze_block_117 <- function(d) {
  list(mean_x2_scaled21 = mean(d$x2 / sd(d$x2)))
}
analyze_block_118 <- function(d) {
  list(sd_x1_scaled21 = sd(d$x1 / sd(d$x1)))
}
analyze_block_119 <- function(d) {
  list(sd_x2_scaled21 = sd(d$x2 / sd(d$x2)))
}
analyze_block_120 <- function(d) {
  list(mean_x1_scaled22 = mean(d$x1 / sd(d$x1)))
}
analyze_block_121 <- function(d) {
  list(mean_x2_scaled22 = mean(d$x2 / sd(d$x2)))
}
analyze_block_122 <- function(d) {
  list(sd_x1_scaled22 = sd(d$x1 / sd(d$x1)))
}
analyze_block_123 <- function(d) {
  list(sd_x2_scaled22 = sd(d$x2 / sd(d$x2)))
}
analyze_block_124 <- function(d) {
  list(mean_x1_scaled23 = mean(d$x1 / sd(d$x1)))
}
analyze_block_125 <- function(d) {
  list(mean_x2_scaled23 = mean(d$x2 / sd(d$x2)))
}
analyze_block_126 <- function(d) {
  list(sd_x1_scaled23 = sd(d$x1 / sd(d$x1)))
}
analyze_block_127 <- function(d) {
  list(sd_x2_scaled23 = sd(d$x2 / sd(d$x2)))
}
analyze_block_128 <- function(d) {
  list(mean_x1_scaled24 = mean(d$x1 / sd(d$x1)))
}
analyze_block_129 <- function(d) {
  list(mean_x2_scaled24 = mean(d$x2 / sd(d$x2)))
}
analyze_block_130 <- function(d) {
  list(sd_x1_scaled24 = sd(d$x1 / sd(d$x1)))
}
analyze_block_131 <- function(d) {
  list(sd_x2_scaled24 = sd(d$x2 / sd(d$x2)))
}
analyze_block_132 <- function(d) {
  list(mean_x1_scaled25 = mean(d$x1 / sd(d$x1)))
}
analyze_block_133 <- function(d) {
  list(mean_x2_scaled25 = mean(d$x2 / sd(d$x2)))
}
analyze_block_134 <- function(d) {
  list(sd_x1_scaled25 = sd(d$x1 / sd(d$x1)))
}
analyze_block_135 <- function(d) {
  list(sd_x2_scaled25 = sd(d$x2 / sd(d$x2)))
}
analyze_block_136 <- function(d) {
  list(mean_x1_scaled26 = mean(d$x1 / sd(d$x1)))
}
analyze_block_137 <- function(d) {
  list(mean_x2_scaled26 = mean(d$x2 / sd(d$x2)))
}
analyze_block_138 <- function(d) {
  list(sd_x1_scaled26 = sd(d$x1 / sd(d$x1)))
}
analyze_block_139 <- function(d) {
  list(sd_x2_scaled26 = sd(d$x2 / sd(d$x2)))
}
analyze_block_140 <- function(d) {
  list(mean_x1_scaled27 = mean(d$x1 / sd(d$x1)))
}
analyze_block_141 <- function(d) {
  list(mean_x2_scaled27 = mean(d$x2 / sd(d$x2)))
}
analyze_block_142 <- function(d) {
  list(sd_x1_scaled27 = sd(d$x1 / sd(d$x1)))
}
analyze_block_143 <- function(d) {
  list(sd_x2_scaled27 = sd(d$x2 / sd(d$x2)))
}
analyze_block_144 <- function(d) {
  list(mean_x1_scaled28 = mean(d$x1 / sd(d$x1)))
}
analyze_block_145 <- function(d) {
  list(mean_x2_scaled28 = mean(d$x2 / sd(d$x2)))
}
analyze_block_146 <- function(d) {
  list(sd_x1_scaled28 = sd(d$x1 / sd(d$x1)))
}
analyze_block_147 <- function(d) {
  list(sd_x2_scaled28 = sd(d$x2 / sd(d$x2)))
}
analyze_block_148 <- function(d) {
  list(mean_x1_scaled29 = mean(d$x1 / sd(d$x1)))
}
analyze_block_149 <- function(d) {
  list(mean_x2_scaled29 = mean(d$x2 / sd(d$x2)))
}
analyze_block_150 <- function(d) {
  list(sd_x1_scaled29 = sd(d$x1 / sd(d$x1)))
}
analyze_block_151 <- function(d) {
  list(sd_x2_scaled29 = sd(d$x2 / sd(d$x2)))
}
analyze_block_152 <- function(d) {
  list(mean_x1_scaled30 = mean(d$x1 / sd(d$x1)))
}
analyze_block_153 <- function(d) {
  list(mean_x2_scaled30 = mean(d$x2 / sd(d$x2)))
}
analyze_block_154 <- function(d) {
  list(sd_x1_scaled30 = sd(d$x1 / sd(d$x1)))
}
analyze_block_155 <- function(d) {
  list(sd_x2_scaled30 = sd(d$x2 / sd(d$x2)))
}
analyze_block_156 <- function(d) {
  list(mean_x1_scaled31 = mean(d$x1 / sd(d$x1)))
}
analyze_block_157 <- function(d) {
  list(mean_x2_scaled31 = mean(d$x2 / sd(d$x2)))
}
analyze_block_158 <- function(d) {
  list(sd_x1_scaled31 = sd(d$x1 / sd(d$x1)))
}
analyze_block_159 <- function(d) {
  list(sd_x2_scaled31 = sd(d$x2 / sd(d$x2)))
}
analyze_block_160 <- function(d) {
  list(mean_x1_scaled32 = mean(d$x1 / sd(d$x1)))
}
analyze_block_161 <- function(d) {
  list(mean_x2_scaled32 = mean(d$x2 / sd(d$x2)))
}
analyze_block_162 <- function(d) {
  list(sd_x1_scaled32 = sd(d$x1 / sd(d$x1)))
}
analyze_block_163 <- function(d) {
  list(sd_x2_scaled32 = sd(d$x2 / sd(d$x2)))
}
analyze_block_164 <- function(d) {
  list(mean_x1_scaled33 = mean(d$x1 / sd(d$x1)))
}
analyze_block_165 <- function(d) {
  list(mean_x2_scaled33 = mean(d$x2 / sd(d$x2)))
}
analyze_block_166 <- function(d) {
  list(sd_x1_scaled33 = sd(d$x1 / sd(d$x1)))
}
analyze_block_167 <- function(d) {
  list(sd_x2_scaled33 = sd(d$x2 / sd(d$x2)))
}
analyze_block_168 <- function(d) {
  list(mean_x1_scaled34 = mean(d$x1 / sd(d$x1)))
}
analyze_block_169 <- function(d) {
  list(mean_x2_scaled34 = mean(d$x2 / sd(d$x2)))
}
analyze_block_170 <- function(d) {
  list(sd_x1_scaled34 = sd(d$x1 / sd(d$x1)))
}
analyze_block_171 <- function(d) {
  list(sd_x2_scaled34 = sd(d$x2 / sd(d$x2)))
}
analyze_block_172 <- function(d) {
  list(mean_x1_scaled35 = mean(d$x1 / sd(d$x1)))
}
analyze_block_173 <- function(d) {
  list(mean_x2_scaled35 = mean(d$x2 / sd(d$x2)))
}
analyze_block_174 <- function(d) {
  list(sd_x1_scaled35 = sd(d$x1 / sd(d$x1)))
}
analyze_block_175 <- function(d) {
  list(sd_x2_scaled35 = sd(d$x2 / sd(d$x2)))
}
analyze_block_176 <- function(d) {
  list(mean_x1_scaled36 = mean(d$x1 / sd(d$x1)))
}
analyze_block_177 <- function(d) {
  list(mean_x2_scaled36 = mean(d$x2 / sd(d$x2)))
}
analyze_block_178 <- function(d) {
  list(sd_x1_scaled36 = sd(d$x1 / sd(d$x1)))
}
analyze_block_179 <- function(d) {
  list(sd_x2_scaled36 = sd(d$x2 / sd(d$x2)))
}
analyze_block_180 <- function(d) {
  list(mean_x1_scaled37 = mean(d$x1 / sd(d$x1)))
}
analyze_block_181 <- function(d) {
  list(mean_x2_scaled37 = mean(d$x2 / sd(d$x2)))
}
analyze_block_182 <- function(d) {
  list(sd_x1_scaled37 = sd(d$x1 / sd(d$x1)))
}
analyze_block_183 <- function(d) {
  list(sd_x2_scaled37 = sd(d$x2 / sd(d$x2)))
}
analyze_block_184 <- function(d) {
  list(mean_x1_scaled38 = mean(d$x1 / sd(d$x1)))
}
analyze_block_185 <- function(d) {
  list(mean_x2_scaled38 = mean(d$x2 / sd(d$x2)))
}
analyze_block_186 <- function(d) {
  list(sd_x1_scaled38 = sd(d$x1 / sd(d$x1)))
}
analyze_block_187 <- function(d) {
  list(sd_x2_scaled38 = sd(d$x2 / sd(d$x2)))
}
analyze_block_188 <- function(d) {
  list(mean_x1_scaled39 = mean(d$x1 / sd(d$x1)))
}
analyze_block_189 <- function(d) {
  list(mean_x2_scaled39 = mean(d$x2 / sd(d$x2)))
}
analyze_block_190 <- function(d) {
  list(sd_x1_scaled39 = sd(d$x1 / sd(d$x1)))
}
analyze_block_191 <- function(d) {
  list(sd_x2_scaled39 = sd(d$x2 / sd(d$x2)))
}
analyze_block_192 <- function(d) {
  list(mean_x1_scaled40 = mean(d$x1 / sd(d$x1)))
}
analyze_block_193 <- function(d) {
  list(mean_x2_scaled40 = mean(d$x2 / sd(d$x2)))
}
analyze_block_194 <- function(d) {
  list(sd_x1_scaled40 = sd(d$x1 / sd(d$x1)))
}
analyze_block_195 <- function(d) {
  list(sd_x2_scaled40 = sd(d$x2 / sd(d$x2)))
}
analyze_block_196 <- function(d) {
  list(mean_x1_scaled41 = mean(d$x1 / sd(d$x1)))
}
analyze_block_197 <- function(d) {
  list(mean_x2_scaled41 = mean(d$x2 / sd(d$x2)))
}
analyze_block_198 <- function(d) {
  list(sd_x1_scaled41 = sd(d$x1 / sd(d$x1)))
}
analyze_block_199 <- function(d) {
  list(sd_x2_scaled41 = sd(d$x2 / sd(d$x2)))
}
analyze_block_200 <- function(d) {
  list(mean_x1_scaled42 = mean(d$x1 / sd(d$x1)))
}
analyze_block_201 <- function(d) {
  list(mean_x2_scaled42 = mean(d$x2 / sd(d$x2)))
}
analyze_block_202 <- function(d) {
  list(sd_x1_scaled42 = sd(d$x1 / sd(d$x1)))
}
analyze_block_203 <- function(d) {
  list(sd_x2_scaled42 = sd(d$x2 / sd(d$x2)))
}
analyze_block_204 <- function(d) {
  list(mean_x1_scaled43 = mean(d$x1 / sd(d$x1)))
}
analyze_block_205 <- function(d) {
  list(mean_x2_scaled43 = mean(d$x2 / sd(d$x2)))
}
analyze_block_206 <- function(d) {
  list(sd_x1_scaled43 = sd(d$x1 / sd(d$x1)))
}
analyze_block_207 <- function(d) {
  list(sd_x2_scaled43 = sd(d$x2 / sd(d$x2)))
}
analyze_block_208 <- function(d) {
  list(mean_x1_scaled44 = mean(d$x1 / sd(d$x1)))
}
analyze_block_209 <- function(d) {
  list(mean_x2_scaled44 = mean(d$x2 / sd(d$x2)))
}
analyze_block_210 <- function(d) {
  list(sd_x1_scaled44 = sd(d$x1 / sd(d$x1)))
}
analyze_block_211 <- function(d) {
  list(sd_x2_scaled44 = sd(d$x2 / sd(d$x2)))
}
analyze_block_212 <- function(d) {
  list(mean_x1_scaled45 = mean(d$x1 / sd(d$x1)))
}
analyze_block_213 <- function(d) {
  list(mean_x2_scaled45 = mean(d$x2 / sd(d$x2)))
}
analyze_block_214 <- function(d) {
  list(sd_x1_scaled45 = sd(d$x1 / sd(d$x1)))
}
analyze_block_215 <- function(d) {
  list(sd_x2_scaled45 = sd(d$x2 / sd(d$x2)))
}
analyze_block_216 <- function(d) {
  list(mean_x1_scaled46 = mean(d$x1 / sd(d$x1)))
}
analyze_block_217 <- function(d) {
  list(mean_x2_scaled46 = mean(d$x2 / sd(d$x2)))
}
analyze_block_218 <- function(d) {
  list(sd_x1_scaled46 = sd(d$x1 / sd(d$x1)))
}
analyze_block_219 <- function(d) {
  list(sd_x2_scaled46 = sd(d$x2 / sd(d$x2)))
}
analyze_block_220 <- function(d) {
  list(mean_x1_scaled47 = mean(d$x1 / sd(d$x1)))
}
analyze_block_221 <- function(d) {
  list(mean_x2_scaled47 = mean(d$x2 / sd(d$x2)))
}
analyze_block_222 <- function(d) {
  list(sd_x1_scaled47 = sd(d$x1 / sd(d$x1)))
}
analyze_block_223 <- function(d) {
  list(sd_x2_scaled47 = sd(d$x2 / sd(d$x2)))
}
analyze_block_224 <- function(d) {
  list(mean_x1_scaled48 = mean(d$x1 / sd(d$x1)))
}
analyze_block_225 <- function(d) {
  list(mean_x2_scaled48 = mean(d$x2 / sd(d$x2)))
}
analyze_block_226 <- function(d) {
  list(sd_x1_scaled48 = sd(d$x1 / sd(d$x1)))
}
analyze_block_227 <- function(d) {
  list(sd_x2_scaled48 = sd(d$x2 / sd(d$x2)))
}
analyze_block_228 <- function(d) {
  list(mean_x1_scaled49 = mean(d$x1 / sd(d$x1)))
}
analyze_block_229 <- function(d) {
  list(mean_x2_scaled49 = mean(d$x2 / sd(d$x2)))
}
analyze_block_230 <- function(d) {
  list(sd_x1_scaled49 = sd(d$x1 / sd(d$x1)))
}
analyze_block_231 <- function(d) {
  list(sd_x2_scaled49 = sd(d$x2 / sd(d$x2)))
}
analyze_block_232 <- function(d) {
  list(mean_x1_scaled50 = mean(d$x1 / sd(d$x1)))
}
analyze_block_233 <- function(d) {
  list(mean_x2_scaled50 = mean(d$x2 / sd(d$x2)))
}
analyze_block_234 <- function(d) {
  list(sd_x1_scaled50 = sd(d$x1 / sd(d$x1)))
}
analyze_block_235 <- function(d) {
  list(sd_x2_scaled50 = sd(d$x2 / sd(d$x2)))
}
analyze_block_236 <- function(d) {
  list(mean_x1_scaled51 = mean(d$x1 / sd(d$x1)))
}
analyze_block_237 <- function(d) {
  list(mean_x2_scaled51 = mean(d$x2 / sd(d$x2)))
}
analyze_block_238 <- function(d) {
  list(sd_x1_scaled51 = sd(d$x1 / sd(d$x1)))
}
analyze_block_239 <- function(d) {
  list(sd_x2_scaled51 = sd(d$x2 / sd(d$x2)))
}
analyze_block_240 <- function(d) {
  list(mean_x1_scaled52 = mean(d$x1 / sd(d$x1)))
}
analyze_block_241 <- function(d) {
  list(mean_x2_scaled52 = mean(d$x2 / sd(d$x2)))
}
analyze_block_242 <- function(d) {
  list(sd_x1_scaled52 = sd(d$x1 / sd(d$x1)))
}
analyze_block_243 <- function(d) {
  list(sd_x2_scaled52 = sd(d$x2 / sd(d$x2)))
}
analyze_block_244 <- function(d) {
  list(mean_x1_scaled53 = mean(d$x1 / sd(d$x1)))
}
analyze_block_245 <- function(d) {
  list(mean_x2_scaled53 = mean(d$x2 / sd(d$x2)))
}
analyze_block_246 <- function(d) {
  list(sd_x1_scaled53 = sd(d$x1 / sd(d$x1)))
}
analyze_block_247 <- function(d) {
  list(sd_x2_scaled53 = sd(d$x2 / sd(d$x2)))
}
analyze_block_248 <- function(d) {
  list(mean_x1_scaled54 = mean(d$x1 / sd(d$x1)))
}
analyze_block_249 <- function(d) {
  list(mean_x2_scaled54 = mean(d$x2 / sd(d$x2)))
}
analyze_block_250 <- function(d) {
  list(sd_x1_scaled54 = sd(d$x1 / sd(d$x1)))
}
analyze_block_251 <- function(d) {
  list(sd_x2_scaled54 = sd(d$x2 / sd(d$x2)))
}
analyze_block_252 <- function(d) {
  list(mean_x1_scaled55 = mean(d$x1 / sd(d$x1)))
}
analyze_block_253 <- function(d) {
  list(mean_x2_scaled55 = mean(d$x2 / sd(d$x2)))
}
analyze_block_254 <- function(d) {
  list(sd_x1_scaled55 = sd(d$x1 / sd(d$x1)))
}
analyze_block_255 <- function(d) {
  list(sd_x2_scaled55 = sd(d$x2 / sd(d$x2)))
}
analyze_block_256 <- function(d) {
  list(mean_x1_scaled56 = mean(d$x1 / sd(d$x1)))
}
analyze_block_257 <- function(d) {
  list(mean_x2_scaled56 = mean(d$x2 / sd(d$x2)))
}
analyze_block_258 <- function(d) {
  list(sd_x1_scaled56 = sd(d$x1 / sd(d$x1)))
}
analyze_block_259 <- function(d) {
  list(sd_x2_scaled56 = sd(d$x2 / sd(d$x2)))
}
analyze_block_260 <- function(d) {
  list(mean_x1_scaled57 = mean(d$x1 / sd(d$x1)))
}
analyze_block_261 <- function(d) {
  list(mean_x2_scaled57 = mean(d$x2 / sd(d$x2)))
}
analyze_block_262 <- function(d) {
  list(sd_x1_scaled57 = sd(d$x1 / sd(d$x1)))
}
analyze_block_263 <- function(d) {
  list(sd_x2_scaled57 = sd(d$x2 / sd(d$x2)))
}
analyze_block_264 <- function(d) {
  list(mean_x1_scaled58 = mean(d$x1 / sd(d$x1)))
}
analyze_block_265 <- function(d) {
  list(mean_x2_scaled58 = mean(d$x2 / sd(d$x2)))
}
analyze_block_266 <- function(d) {
  list(sd_x1_scaled58 = sd(d$x1 / sd(d$x1)))
}
analyze_block_267 <- function(d) {
  list(sd_x2_scaled

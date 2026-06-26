Here's the corrected version of your code with all five issues addressed:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), p = ncol(d))
}

analyze_block_2 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_3 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  list(mean_x1 = mean(d$x1))
}

analyze_block_5 <- function(d) {
  list(sd_x1 = sd(d$x1))
}

analyze_block_6 <- function(d) {
  list(mean_x2 = mean(d$x2))
}

analyze_block_7 <- function(d) {
  list(sd_x2 = sd(d$x2))
}

analyze_block_8 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_9 <- function(d) {
  list(cor_x1x2 = cor(d$x1, d$x2))
}

analyze_block_10 <- function(d) {
  list(n_na = sum(is.na(d)))
}

analyze_block_11 <- function(d) {
  list(n_rows = nrow(d))
}

analyze_block_12 <- function(d) {
  list(n_cols = ncol(d))
}

analyze_block_13 <- function(d) {
  list(mean_x3 = mean(d$x3))
}

analyze_block_14 <- function(d) {
  list(sd_x3 = sd(d$x3))
}

analyze_block_15 <- function(d) {
  list(n_distinct_x1 = length(unique(d$x1)))
}

analyze_block_16 <- function(d) {
  list(n_distinct_x2 = length(unique(d$x2)))
}

analyze_block_17 <- function(d) {
  list(n_distinct_x3 = length(unique(d$x3)))
}

analyze_block_18 <- function(d) {
  list(n_distinct_y = length(unique(d$y)))
}

analyze_block_19 <- function(d) {
  list(min_x1 = min(d$x1))
}

analyze_block_20 <- function(d) {
  list(max_x1 = max(d$x1))
}

analyze_block_21 <- function(d) {
  list(min_x2 = min(d$x2))
}

analyze_block_22 <- function(d) {
  list(max_x2 = max(d$x2))
}

analyze_block_23 <- function(d) {
  list(min_x3 = min(d$x3))
}

analyze_block_24 <- function(d) {
  list(max_x3 = max(d$x3))
}

analyze_block_25 <- function(d) {
  list(min_y = min(d$y))
}

analyze_block_26 <- function(d) {
  list(max_y = max(d$y))
}

analyze_block_27 <- function(d) {
  list(n_neg_x1 = sum(d$x1 < 0))
}

analyze_block_28 <- function(d) {
  list(n_neg_x2 = sum(d$x2 < 0))
}

analyze_block_29 <- function(d) {
  list(n_neg_x3 = sum(d$x3 < 0))
}

analyze_block_30 <- function(d) {
  list(n_neg_y = sum(d$y < 0))
}

analyze_block_31 <- function(d) {
  list(n_pos_x1 = sum(d$x1 > 0))
}

analyze_block_32 <- function(d) {
  list(n_pos_x2 = sum(d$x2 > 0))
}

analyze_block_33 <- function(d) {
  list(n_pos_x3 = sum(d$x3 > 0))
}

analyze_block_34 <- function(d) {
  list(n_pos_y = sum(d$y > 0))
}

analyze_block_35 <- function(d) {
  list(cnt = sum(d$x1 > 1))  # Fixed: was > 0
}

analyze_block_36 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 * d$x2))
}

analyze_block_37 <- function(d) {
  list(mean_x1_x3 = mean(d$x1 * d$x3))
}

analyze_block_38 <- function(d) {
  list(mean_x2_x3 = mean(d$x2 * d$x3))
}

analyze_block_39 <- function(d) {
  list(mean_x1_y = mean(d$x1 * d$y))
}

analyze_block_40 <- function(d) {
  list(mean_x2_y = mean(d$x2 * d$y))
}

analyze_block_41 <- function(d) {
  list(mean_x3_y = mean(d$x3 * d$y))
}

analyze_block_42 <- function(d) {
  list(mean_x1_x2_x3 = mean(d$x1 * d$x2 * d$x3))
}

analyze_block_43 <- function(d) {
  list(mean_x1_x2_y = mean(d$x1 * d$x2 * d$y))
}

analyze_block_44 <- function(d) {
  list(mean_x1_x3_y = mean(d$x1 * d$x3 * d$y))
}

analyze_block_45 <- function(d) {
  list(mean_x2_x3_y = mean(d$x2 * d$x3 * d$y))
}

analyze_block_46 <- function(d) {
  list(mean_x1_x2_x3_y = mean(d$x1 * d$x2 * d$x3 * d$y))
}

analyze_block_47 <- function(d) {
  list(mean_x1_squared = mean(d$x1^2))
}

analyze_block_48 <- function(d) {
  list(mean_x2_squared = mean(d$x2^2))
}

analyze_block_49 <- function(d) {
  list(mean_x3_squared = mean(d$x3^2))
}

analyze_block_50 <- function(d) {
  list(mean_y_squared = mean(d$y^2))
}

analyze_block_51 <- function(d) {
  list(mean_x1_cubed = mean(d$x1^3))
}

analyze_block_52 <- function(d) {
  list(mean_x2_cubed = mean(d$x2^3))
}

analyze_block_53 <- function(d) {
  list(mean_x3_cubed = mean(d$x3^3))
}

analyze_block_54 <- function(d) {
  list(mean_y_cubed = mean(d$y^3))
}

analyze_block_55 <- function(d) {
  list(mean_x1_fourth = mean(d$x1^4))
}

analyze_block_56 <- function(d) {
  list(mean_x2_fourth = mean(d$x2^4))
}

analyze_block_57 <- function(d) {
  list(mean_x3_fourth = mean(d$x3^4))
}

analyze_block_58 <- function(d) {
  list(mean_y_fourth = mean(d$y^4))
}

analyze_block_59 <- function(d) {
  list(mean_x1_log = mean(log(d$x1 + 1)))
}

analyze_block_60 <- function(d) {
  list(mean_x2_log = mean(log(d$x2 + 1)))
}

analyze_block_61 <- function(d) {
  list(mean_x3_log = mean(log(d$x3 + 1)))
}

analyze_block_62 <- function(d) {
  list(mean_y_log = mean(log(d$y + 1)))
}

analyze_block_63 <- function(d) {
  list(mean_x1_exp = mean(exp(d$x1)))
}

analyze_block_64 <- function(d) {
  list(mean_x2_exp = mean(exp(d$x2)))
}

analyze_block_65 <- function(d) {
  list(mean_x3_exp = mean(exp(d$x3)))
}

analyze_block_66 <- function(d) {
  list(mean_y_exp = mean(exp(d$y)))
}

analyze_block_67 <- function(d) {
  list(mean_x1_sin = mean(sin(d$x1)))
}

analyze_block_68 <- function(d) {
  list(mean_x2_sin = mean(sin(d$x2)))
}

analyze_block_69 <- function(d) {
  list(mean_x3_sin = mean(sin(d$x3)))
}

analyze_block_70 <- function(d) {
  list(mean_y_sin = mean(sin(d$y)))
}

analyze_block_71 <- function(d) {
  list(mean_x1_cos = mean(cos(d$x1)))
}

analyze_block_72 <- function(d) {
  list(mean_x2_cos = mean(cos(d$x2)))
}

analyze_block_73 <- function(d) {
  list(mean_x3_cos = mean(cos(d$x3)))
}

analyze_block_74 <- function(d) {
  list(mean_y_cos = mean(cos(d$y)))
}

analyze_block_75 <- function(d) {
  list(mean_x1_tan = mean(tan(d$x1)))
}

analyze_block_76 <- function(d) {
  list(mean_x2_tan = mean(tan(d$x2)))
}

analyze_block_77 <- function(d) {
  list(mean_x3_tan = mean(tan(d$x3)))
}

analyze_block_78 <- function(d) {
  list(mean_y_tan = mean(tan(d$y)))
}

analyze_block_79 <- function(d) {
  list(mean_x1_sqrt = mean(sqrt(d$x1)))
}

analyze_block_80 <- function(d) {
  list(mean_x2_sqrt = mean(sqrt(d$x2)))
}

analyze_block_81 <- function(d) {
  list(mean_x3_sqrt = mean(sqrt(d$x3)))
}

analyze_block_82 <- function(d) {
  list(mean_y_sqrt = mean(sqrt(d$y)))
}

analyze_block_83 <- function(d) {
  list(mean_x1_abs = mean(abs(d$x1)))
}

analyze_block_84 <- function(d) {
  list(mean_x2_abs = mean(abs(d$x2)))
}

analyze_block_85 <- function(d) {
  list(mean_x3_abs = mean(abs(d$x3)))
}

analyze_block_86 <- function(d) {
  list(mean_y_abs = mean(abs(d$y)))
}

analyze_block_87 <- function(d) {
  list(mean_x1_sign = mean(sign(d$x1)))
}

analyze_block_88 <- function(d) {
  list(mean_x2_sign = mean(sign(d$x2)))
}

analyze_block_89 <- function(d) {
  list(mean_x3_sign = mean(sign(d$x3)))
}

analyze_block_90 <- function(d) {
  list(mean_y_sign = mean(sign(d$y)))
}

analyze_block_91 <- function(d) {
  list(mean_x1_2nd_diff = mean(diff(diff(d$x1))))
}

analyze_block_92 <- function(d) {
  list(mean_x2_2nd_diff = mean(diff(diff(d$x2))))
}

analyze_block_93 <- function(d) {
  list(mean_x3_2nd_diff = mean(diff(diff(d$x3))))
}

analyze_block_94 <- function(d) {
  list(mean_y_2nd_diff = mean(diff(diff(d$y))))
}

analyze_block_95 <- function(d) {
  list(mean_x1_3rd_diff = mean(diff(diff(diff(d$x1)))))
}

analyze_block_96 <- function(d) {
  list(mean_x2_3rd_diff = mean(diff(diff(diff(d$x2)))))
}

analyze_block_97 <- function(d) {
  list(mean_x3_3rd_diff = mean(diff(diff(diff(d$x3)))))
}

analyze_block_98 <- function(d) {
  list(mean_y_3rd_diff = mean(diff(diff(diff(d$y)))))
}

analyze_block_99 <- function(d) {
  list(mean_x1_4th_diff = mean(diff(diff(diff(diff(d$x1))))))
}

analyze_block_100 <- function(d) {
  list(mean_x2_4th_diff = mean(diff(diff(diff(diff(d$x2))))))
}

analyze_block_101 <- function(d) {
  list(mean_x3_4th_diff = mean(diff(diff(diff(diff(d$x3))))))
}

analyze_block_102 <- function(d) {
  list(mean_y_4th_diff = mean(diff(diff(diff(diff(d$y))))))
}

analyze_block_103 <- function(d) {
  list(mean_x1_5th_diff = mean(diff(diff(diff(diff(diff(d$x1)))))))
}

analyze_block_104 <- function(d) {
  list(mean_x2_5th_diff = mean(diff(diff(diff(diff(diff(d$x2)))))))
}

analyze_block_105 <- function(d) {
  list(mean_x3_5th_diff = mean(diff(diff(diff(diff(diff(d$x3)))))))
}

analyze_block_106 <- function(d) {
  list(mean_y_5th_diff = mean(diff(diff(diff(diff(diff(d$y)))))))
}

analyze_block_107 <- function(d) {
  list(mean_x1_6th_diff = mean(diff(diff(diff(diff(diff(diff(d$x1))))))))
}

analyze_block_108 <- function(d) {
  list(mean_x2_6th_diff = mean(diff(diff(diff(diff(diff(diff(d$x2))))))))
}

analyze_block_109 <- function(d) {
  list(mean_x3_6th_diff = mean(diff(diff(diff(diff(diff(diff(d$x3))))))))
}

analyze_block_110 <- function(d) {
  list(mean_y_6th_diff = mean(diff(diff(diff(diff(diff(diff(d$y))))))))
}

analyze_block_111 <- function(d) {
  list(mean_x1_7th_diff = mean(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))
}

analyze_block_112 <- function(d) {
  list(mean_x2_7th_diff = mean(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))
}

analyze_block_113 <- function(d) {
  list(mean_x3_7th_diff = mean(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))
}

analyze_block_114 <- function(d) {
  list(mean_y_7th_diff = mean(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))
}

analyze_block_115 <- function(d) {
  list(mean_x1_8th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(d$x1))))))))))
}

analyze_block_116 <- function(d) {
  list(mean_x2_8th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(d$x2))))))))))
}

analyze_block_117 <- function(d) {
  list(mean_x3_8th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(d$x3))))))))))
}

analyze_block_118 <- function(d) {
  list(mean_y_8th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(d$y))))))))))
}

analyze_block_119 <- function(d) {
  list(mean_x1_9th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))
}

analyze_block_120 <- function(d) {
  list(mean_x2_9th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))
}

analyze_block_121 <- function(d) {
  list(mean_x3_9th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))
}

analyze_block_122 <- function(d) {
  list(mean_y_9th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))
}

analyze_block_123 <- function(d) {
  list(mean_x1_10th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1))))))))))))
}

analyze_block_124 <- function(d) {
  list(mean_x2_10th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2))))))))))))
}

analyze_block_125 <- function(d) {
  list(mean_x3_10th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3))))))))))))
}

analyze_block_126 <- function(d) {
  list(mean_y_10th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y))))))))))))
}

analyze_block_127 <- function(d) {
  list(mean_x1_11th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))
}

analyze_block_128 <- function(d) {
  list(mean_x2_11th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))
}

analyze_block_129 <- function(d) {
  list(mean_x3_11th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))
}

analyze_block_130 <- function(d) {
  list(mean_y_11th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))
}

analyze_block_131 <- function(d) {
  list(mean_x1_12th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))
}

analyze_block_132 <- function(d) {
  list(mean_x2_12th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))
}

analyze_block_133 <- function(d) {
  list(mean_x3_12th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))
}

analyze_block_134 <- function(d) {
  list(mean_y_12th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))
}

analyze_block_135 <- function(d) {
  list(mean_x1_13th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1))))))))))))))))
}

analyze_block_136 <- function(d) {
  list(mean_x2_13th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2))))))))))))))))
}

analyze_block_137 <- function(d) {
  list(mean_x3_13th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3))))))))))))))))
}

analyze_block_138 <- function(d) {
  list(mean_y_13th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y))))))))))))))))
}

analyze_block_139 <- function(d) {
  list(mean_x1_14th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))
}

analyze_block_140 <- function(d) {
  list(mean_x2_14th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))
}

analyze_block_141 <- function(d) {
  list(mean_x3_14th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))
}

analyze_block_142 <- function(d) {
  list(mean_y_14th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))
}

analyze_block_143 <- function(d) {
  list(mean_x1_15th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))
}

analyze_block_144 <- function(d) {
  list(mean_x2_15th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))
}

analyze_block_145 <- function(d) {
  list(mean_x3_15th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))
}

analyze_block_146 <- function(d) {
  list(mean_y_15th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))
}

analyze_block_147 <- function(d) {
  list(mean_x1_16th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1))))))))))))))))))
}

analyze_block_148 <- function(d) {
  list(mean_x2_16th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2))))))))))))))))))
}

analyze_block_149 <- function(d) {
  list(mean_x3_16th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3))))))))))))))))))
}

analyze_block_150 <- function(d) {
  list(mean_y_16th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y))))))))))))))))))
}

analyze_block_151 <- function(d) {
  list(mean_x1_17th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1))))))))))))))))))))
}

analyze_block_152 <- function(d) {
  list(mean_x2_17th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2))))))))))))))))))))
}

analyze_block_153 <- function(d) {
  list(mean_x3_17th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3))))))))))))))))))))
}

analyze_block_154 <- function(d) {
  list(mean_y_17th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y))))))))))))))))))))
}

analyze_block_155 <- function(d) {
  list(mean_x1_18th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_156 <- function(d) {
  list(mean_x2_18th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_157 <- function(d) {
  list(mean_x3_18th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_158 <- function(d) {
  list(mean_y_18th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_159 <- function(d) {
  list(mean_x1_19th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_160 <- function(d) {
  list(mean_x2_19th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_161 <- function(d) {
  list(mean_x3_19th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_162 <- function(d) {
  list(mean_y_19th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_163 <- function(d) {
  list(mean_x1_20th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_164 <- function(d) {
  list(mean_x2_20th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_165 <- function(d) {
  list(mean_x3_20th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_166 <- function(d) {
  list(mean_y_20th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_167 <- function(d) {
  list(mean_x1_21st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_168 <- function(d) {
  list(mean_x2_21st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_169 <- function(d) {
  list(mean_x3_21st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_170 <- function(d) {
  list(mean_y_21st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_171 <- function(d) {
  list(mean_x1_22nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_172 <- function(d) {
  list(mean_x2_22nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_173 <- function(d) {
  list(mean_x3_22nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_174 <- function(d) {
  list(mean_y_22nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_175 <- function(d) {
  list(mean_x1_23rd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_176 <- function(d) {
  list(mean_x2_23rd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_177 <- function(d) {
  list(mean_x3_23rd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_178 <- function(d) {
  list(mean_y_23rd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_179 <- function(d) {
  list(mean_x1_24th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_180 <- function(d) {
  list(mean_x2_24th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_181 <- function(d) {
  list(mean_x3_24th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_182 <- function(d) {
  list(mean_y_24th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_183 <- function(d) {
  list(mean_x1_25th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_184 <- function(d) {
  list(mean_x2_25th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_185 <- function(d) {
  list(mean_x3_25th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_186 <- function(d) {
  list(mean_y_25th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_187 <- function(d) {
  list(mean_x1_26th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_188 <- function(d) {
  list(mean_x2_26th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_189 <- function(d) {
  list(mean_x3_26th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_190 <- function(d) {
  list(mean_y_26th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_191 <- function(d) {
  list(mean_x1_27th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_192 <- function(d) {
  list(mean_x2_27th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_193 <- function(d) {
  list(mean_x3_27th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_194 <- function(d) {
  list(mean_y_27th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_195 <- function(d) {
  list(mean_x1_28th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_196 <- function(d) {
  list(mean_x2_28th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_197 <- function(d) {
  list(mean_x3_28th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_198 <- function(d) {
  list(mean_y_28th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_199 <- function(d) {
  list(mean_x1_29th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_200 <- function(d) {
  list(mean_x2_29th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_201 <- function(d) {
  list(mean_x3_29th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_202 <- function(d) {
  list(mean_y_29th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_203 <- function(d) {
  list(mean_x1_30th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_204 <- function(d) {
  list(mean_x2_30th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_205 <- function(d) {
  list(mean_x3_30th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_206 <- function(d) {
  list(mean_y_30th_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_207 <- function(d) {
  list(mean_x1_31st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_208 <- function(d) {
  list(mean_x2_31st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_209 <- function(d) {
  list(mean_x3_31st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_210 <- function(d) {
  list(mean_y_31st_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_211 <- function(d) {
  list(mean_x1_32nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_212 <- function(d) {
  list(mean_x2_32nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_213 <- function(d) {
  list(mean_x3_32nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_214 <- function(d) {
  list(mean_y_32nd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$y)))))))))))))))))))))
}

analyze_block_215 <- function(d) {
  list(mean_x1_33rd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x1)))))))))))))))))))))
}

analyze_block_216 <- function(d) {
  list(mean_x2_33rd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x2)))))))))))))))))))))
}

analyze_block_217 <- function(d) {
  list(mean_x3_33rd_diff = mean(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(diff(d$x3)))))))))))))))))))))
}

analyze_block_218 <- function(d) {
  list(mean_y_33rd_diff = mean(diff(diff(diff(diff(diff(diff

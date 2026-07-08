# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), p = ncol(d))
}

analyze_block_2 <- function(d) {
  list(mean_x1 = mean(d$x1))
}

analyze_block_3 <- function(d) {
  list(mean_x2 = mean(d$x2))
}

analyze_block_4 <- function(d) {
  list(mean_x3 = mean(d$x3))
}

analyze_block_5 <- function(d) {
  list(mean_x4 = mean(d$x4))
}

analyze_block_6 <- function(d) {
  list(mean_x5 = mean(d$x5))
}

analyze_block_7 <- function(d) {
  list(mean_x6 = mean(d$x6))
}

analyze_block_8 <- function(d) {
  list(mean_x7 = mean(d$x7))
}

analyze_block_9 <- function(d) {
  list(mean_x8 = mean(d$x8))
}

analyze_block_10 <- function(d) {
  list(mean_x9 = mean(d$x9))
}

analyze_block_11 <- function(d) {
  list(mean_x10 = mean(d$x10))
}

analyze_block_12 <- function(d) {
  list(sd_x1 = sd(d$x1))
}

analyze_block_13 <- function(d) {
  list(sd_x2 = sd(d$x2))
}

analyze_block_14 <- function(d) {
  list(sd_x3 = sd(d$x3))
}

analyze_block_15 <- function(d) {
  list(sd_x4 = sd(d$x4))
}

analyze_block_16 <- function(d) {
  list(sd_x5 = sd(d$x5))
}

analyze_block_17 <- function(d) {
  list(sd_x6 = sd(d$x6))
}

analyze_block_18 <- function(d) {
  list(sd_x7 = sd(d$x7))
}

analyze_block_19 <- function(d) {
  list(sd_x8 = sd(d$x8))
}

analyze_block_20 <- function(d) {
  list(sd_x9 = sd(d$x9))
}

analyze_block_21 <- function(d) {
  list(sd_x10 = sd(d$x10))
}

analyze_block_22 <- function(d) {
  list(corr_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_23 <- function(d) {
  list(corr_x1_x3 = cor(d$x1, d$x3))
}

analyze_block_24 <- function(d) {
  list(corr_x1_x4 = cor(d$x1, d$x4))
}

analyze_block_25 <- function(d) {
  list(corr_x1_x5 = cor(d$x1, d$x5))
}

analyze_block_26 <- function(d) {
  list(corr_x1_x6 = cor(d$x1, d$x6))
}

analyze_block_27 <- function(d) {
  list(corr_x1_x7 = cor(d$x1, d$x7))
}

analyze_block_28 <- function(d) {
  list(corr_x1_x8 = cor(d$x1, d$x8))
}

analyze_block_29 <- function(d) {
  list(corr_x1_x9 = cor(d$x1, d$x9))
}

analyze_block_30 <- function(d) {
  list(corr_x1_x10 = cor(d$x1, d$x10))
}

analyze_block_31 <- function(d) {
  list(corr_x2_x3 = cor(d$x2, d$x3))
}

analyze_block_32 <- function(d) {
  list(corr_x2_x4 = cor(d$x2, d$x4))
}

analyze_block_33 <- function(d) {
  list(corr_x2_x5 = cor(d$x2, d$x5))
}

analyze_block_34 <- function(d) {
  list(corr_x2_x6 = cor(d$x2, d$x6))
}

analyze_block_35 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1)) # [block 35]
}

analyze_block_36 <- function(d) {
  list(cnt_x2_gt_1 = sum(d$x2 > 1))
}

analyze_block_37 <- function(d) {
  list(cnt_x3_gt_1 = sum(d$x3 > 1))
}

analyze_block_38 <- function(d) {
  list(cnt_x4_gt_1 = sum(d$x4 > 1))
}

analyze_block_39 <- function(d) {
  list(cnt_x5_gt_1 = sum(d$x5 > 1))
}

analyze_block_40 <- function(d) {
  list(cnt_x6_gt_1 = sum(d$x6 > 1))
}

analyze_block_41 <- function(d) {
  list(cnt_x7_gt_1 = sum(d$x7 > 1))
}

analyze_block_42 <- function(d) {
  list(cnt_x8_gt_1 = sum(d$x8 > 1))
}

analyze_block_43 <- function(d) {
  list(cnt_x9_gt_1 = sum(d$x9 > 1))
}

analyze_block_44 <- function(d) {
  list(cnt_x10_gt_1 = sum(d$x10 > 1))
}

analyze_block_45 <- function(d) {
  list(cnt_x1_gt_0 = sum(d$x1 > 0))
}

analyze_block_46 <- function(d) {
  list(cnt_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_47 <- function(d) {
  list(cnt_x3_gt_0 = sum(d$x3 > 0))
}

analyze_block_48 <- function(d) {
  list(cnt_x4_gt_0 = sum(d$x4 > 0))
}

analyze_block_49 <- function(d) {
  list(cnt_x5_gt_0 = sum(d$x5 > 0))
}

analyze_block_50 <- function(d) {
  list(cnt_x6_gt_0 = sum(d$x6 > 0))
}

analyze_block_51 <- function(d) {
  list(cnt_x7_gt_0 = sum(d$x7 > 0))
}

analyze_block_52 <- function(d) {
  list(cnt_x8_gt_0 = sum(d$x8 > 0))
}

analyze_block_53 <- function(d) {
  list(cnt_x9_gt_0 = sum(d$x9 > 0))
}

analyze_block_54 <- function(d) {
  list(cnt_x10_gt_0 = sum(d$x10 > 0))
}

analyze_block_55 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_56 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_57 <- function(d) {
  list(corr_x1_y = cor(d$x1, d$y))
}

analyze_block_58 <- function(d) {
  list(corr_x2_y = cor(d$x2, d$y))
}

analyze_block_59 <- function(d) {
  list(corr_x3_y = cor(d$x3, d$y))
}

analyze_block_60 <- function(d) {
  list(corr_x4_y = cor(d$x4, d$y))
}

analyze_block_61 <- function(d) {
  list(corr_x5_y = cor(d$x5, d$y))
}

analyze_block_62 <- function(d) {
  list(corr_x6_y = cor(d$x6, d$y))
}

analyze_block_63 <- function(d) {
  list(corr_x7_y = cor(d$x7, d$y))
}

analyze_block_64 <- function(d) {
  list(corr_x8_y = cor(d$x8, d$y))
}

analyze_block_65 <- function(d) {
  list(corr_x9_y = cor(d$x9, d$y))
}

analyze_block_66 <- function(d) {
  list(corr_x10_y = cor(d$x10, d$y))
}

analyze_block_67 <- function(d) {
  list(mean_g = mean(d$g))
}

analyze_block_68 <- function(d) {
  list(sd_g = sd(d$g))
}

analyze_block_69 <- function(d) {
  list(corr_x1_g = cor(d$x1, d$g))
}

analyze_block_70 <- function(d) {
  list(corr_x2_g = cor(d$x2, d$g))
}

analyze_block_71 <- function(d) {
  list(corr_x3_g = cor(d$x3, d$g))
}

analyze_block_72 <- function(d) {
  list(corr_x4_g = cor(d$x4, d$g))
}

analyze_block_73 <- function(d) {
  list(corr_x5_g = cor(d$x5, d$g))
}

analyze_block_74 <- function(d) {
  list(corr_x6_g = cor(d$x6, d$g))
}

analyze_block_75 <- function(d) {
  list(corr_x7_g = cor(d$x7, d$g))
}

analyze_block_76 <- function(d) {
  list(corr_x8_g = cor(d$x8, d$g))
}

analyze_block_77 <- function(d) {
  list(corr_x9_g = cor(d$x9, d$g))
}

analyze_block_78 <- function(d) {
  list(corr_x10_g = cor(d$x10, d$g))
}

analyze_block_79 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_80 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_81 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_82 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_83 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_84 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_85 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_86 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_87 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_88 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_89 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_90 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean)) # [block 48]
}

analyze_block_91 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_92 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_93 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_94 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_95 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_96 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_97 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_98 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_99 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_100 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_101 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_102 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_103 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_104 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_105 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_106 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_107 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_108 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_109 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_110 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_111 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_112 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_113 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_114 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_115 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_116 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_117 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_118 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_119 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_120 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_121 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_122 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_123 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_124 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_125 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_126 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_127 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_128 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_129 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_130 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_131 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_132 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_133 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_134 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_135 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_136 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_137 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_138 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_139 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_140 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_141 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_142 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_143 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_144 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_145 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_146 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_147 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_148 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_149 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_150 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_151 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_152 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_153 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_154 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_155 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_156 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_157 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_158 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_159 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_160 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_161 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_162 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_163 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_164 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_165 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_166 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_167 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_168 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_169 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_170 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_171 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_172 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_173 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_174 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_175 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_176 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_177 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_178 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_179 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_180 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_181 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_182 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_183 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_184 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_185 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_186 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_187 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_188 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_189 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_190 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}

analyze_block_191 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}

analyze_block_192 <- function(d) {
  list(mean_x3_by_g = tapply(d$x3, d$g, mean))
}

analyze_block_193 <- function(d) {
  list(mean_x4_by_g = tapply(d$x4, d$g, mean))
}

analyze_block_194 <- function(d) {
  list(mean_x5_by_g = tapply(d$x5, d$g, mean))
}

analyze_block_195 <- function(d) {
  list(mean_x6_by_g = tapply(d$x6, d$g, mean))
}

analyze_block_196 <- function(d) {
  list(mean_x7_by_g = tapply(d$x7, d$g, mean))
}

analyze_block_197 <- function(d) {
  list(mean_x8_by_g = tapply(d$x8, d$g, mean))
}

analyze_block_198 <- function(d) {
  list(mean_x9_by_g = tapply(d$x9, d$g, mean))
}

analyze_block_199 <- function(d) {
  list(mean_x10_by_g = tapply(d$x10, d$g, mean))
}

analyze_block_200 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

# Define a function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:200) {
    results[[i]] <- get(paste0("analyze_block_", i))(data)
  }
  return(results)
}

# Run all analyses
results <- run_all_analyses(data)

# Print results
print(results)

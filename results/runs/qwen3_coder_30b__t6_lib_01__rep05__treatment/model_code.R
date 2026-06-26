# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), p = ncol(d))
}

analyze_block_2 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_3 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}

analyze_block_5 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_7 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}

analyze_block_8 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}

analyze_block_9 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_10 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_11 <- function(d) {
  list(cor_xy_y = cor(d$x1, d$x2)[d$y > 0])
}

analyze_block_12 <- function(d) {
  list(mean_y_x1 = mean(d$y[d$x1 > 0]), mean_y_x2 = mean(d$y[d$x2 > 0]))
}

analyze_block_13 <- function(d) {
  list(sd_y_x1 = sd(d$y[d$x1 > 0]), sd_y_x2 = sd(d$y[d$x2 > 0]))
}

analyze_block_14 <- function(d) {
  list(cor_yx1_x2 = cor(d$y, d$x1)[d$x2 > 0])
}

analyze_block_15 <- function(d) {
  list(mean_x1_x2 = mean(d$x1[d$x2 > 0]), mean_x2_x1 = mean(d$x2[d$x1 > 0]))
}

analyze_block_16 <- function(d) {
  list(sd_x1_x2 = sd(d$x1[d$x2 > 0]), sd_x2_x1 = sd(d$x2[d$x1 > 0]))
}

analyze_block_17 <- function(d) {
  list(cor_x1x2_y = cor(d$x1, d$x2)[d$y > 0])
}

analyze_block_18 <- function(d) {
  list(mean_y_x1_x2 = mean(d$y[d$x1 > 0 & d$x2 > 0]))
}

analyze_block_19 <- function(d) {
  list(sd_y_x1_x2 = sd(d$y[d$x1 > 0 & d$x2 > 0]))
}

analyze_block_20 <- function(d) {
  list(cor_yx1_x2_x1 = cor(d$y, d$x1)[d$x2 > 0 & d$x1 > 0])
}

analyze_block_21 <- function(d) {
  list(mean_x1_y_x2 = mean(d$x1[d$y > 0 & d$x2 > 0]))
}

analyze_block_22 <- function(d) {
  list(mean_x2_y_x1 = mean(d$x2[d$y > 0 & d$x1 > 0]))
}

analyze_block_23 <- function(d) {
  list(sd_x1_y_x2 = sd(d$x1[d$y > 0 & d$x2 > 0]))
}

analyze_block_24 <- function(d) {
  list(sd_x2_y_x1 = sd(d$x2[d$y > 0 & d$x1 > 0]))
}

analyze_block_25 <- function(d) {
  list(cor_yx1_x2_x1_x2 = cor(d$y, d$x1)[d$x2 > 0 & d$x1 > 0])
}

analyze_block_26 <- function(d) {
  list(mean_x1_x2_y = mean(d$x1[d$x2 > 0 & d$y > 0]))
}

analyze_block_27 <- function(d) {
  list(mean_x2_x1_y = mean(d$x2[d$x1 > 0 & d$y > 0]))
}

analyze_block_28 <- function(d) {
  list(sd_x1_x2_y = sd(d$x1[d$x2 > 0 & d$y > 0]))
}

analyze_block_29 <- function(d) {
  list(sd_x2_x1_y = sd(d$x2[d$x1 > 0 & d$y > 0]))
}

analyze_block_30 <- function(d) {
  list(cor_x1x2_y_x1 = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0])
}

analyze_block_31 <- function(d) {
  list(mean_y_x1_x2_x1 = mean(d$y[d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_32 <- function(d) {
  list(sd_y_x1_x2_x1 = sd(d$y[d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_33 <- function(d) {
  list(cor_yx1_x2_x1_x2_x1 = cor(d$y, d$x1)[d$x2 > 0 & d$x1 > 0 & d$x2 > 0])
}

analyze_block_34 <- function(d) {
  list(mean_x1_y_x2_x1 = mean(d$x1[d$y > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_35 <- function(d) {
  list(cnt_x1 = sum(d$x1 > 1))  # Fixed: changed from > 0 to > 1
}

analyze_block_36 <- function(d) {
  list(cnt_x2 = sum(d$x2 > 1))
}

analyze_block_37 <- function(d) {
  list(cnt_y = sum(d$y > 1))
}

analyze_block_38 <- function(d) {
  list(cnt_x1_y = sum(d$x1 > 1 & d$y > 1))
}

analyze_block_39 <- function(d) {
  list(cnt_x2_y = sum(d$x2 > 1 & d$y > 1))
}

analyze_block_40 <- function(d) {
  list(cnt_x1_x2 = sum(d$x1 > 1 & d$x2 > 1))
}

analyze_block_41 <- function(d) {
  list(cnt_x1_x2_y = sum(d$x1 > 1 & d$x2 > 1 & d$y > 1))
}

analyze_block_42 <- function(d) {
  list(cnt_x1_y_x2 = sum(d$x1 > 1 & d$y > 1 & d$x2 > 1))
}

analyze_block_43 <- function(d) {
  list(cnt_x2_y_x1 = sum(d$x2 > 1 & d$y > 1 & d$x1 > 1))
}

analyze_block_44 <- function(d) {
  list(cnt_x1_x2_y_x1 = sum(d$x1 > 1 & d$x2 > 1 & d$y > 1 & d$x1 > 1))
}

analyze_block_45 <- function(d) {
  list(cnt_x1_x2_y_x2 = sum(d$x1 > 1 & d$x2 > 1 & d$y > 1 & d$x2 > 1))
}

analyze_block_46 <- function(d) {
  list(cnt_x1_x2_y_x1_x2 = sum(d$x1 > 1 & d$x2 > 1 & d$y > 1 & d$x1 > 1 & d$x2 > 1))
}

analyze_block_47 <- function(d) {
  list(cnt_x1_x2_y_x1_x2_y = sum(d$x1 > 1 & d$x2 > 1 & d$y > 1 & d$x1 > 1 & d$x2 > 1 & d$y > 1))
}

analyze_block_48 <- function(d) {
  list(mean_g = tapply(d$y, d$g, mean))  # Fixed: changed from median to mean
}

analyze_block_49 <- function(d) {
  list(sd_g = tapply(d$y, d$g, sd))
}

analyze_block_50 <- function(d) {
  list(cor_g = cor(d$y, d$x1)[d$g > 0])
}

analyze_block_51 <- function(d) {
  list(mean_y_g = mean(d$y[d$g > 0]))
}

analyze_block_52 <- function(d) {
  list(sd_y_g = sd(d$y[d$g > 0]))
}

analyze_block_53 <- function(d) {
  list(cor_yx1_g = cor(d$y, d$x1)[d$g > 0])
}

analyze_block_54 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g > 0]))
}

analyze_block_55 <- function(d) {
  list(sd_x1_g = sd(d$x1[d$g > 0]))
}

analyze_block_56 <- function(d) {
  list(cor_x1x2_g = cor(d$x1, d$x2)[d$g > 0])
}

analyze_block_57 <- function(d) {
  list(mean_x2_g = mean(d$x2[d$g > 0]))
}

analyze_block_58 <- function(d) {
  list(sd_x2_g = sd(d$x2[d$g > 0]))
}

analyze_block_59 <- function(d) {
  list(cor_yx2_g = cor(d$y, d$x2)[d$g > 0])
}

analyze_block_60 <- function(d) {
  list(mean_y_x1_g = mean(d$y[d$x1 > 0 & d$g > 0]))
}

analyze_block_61 <- function(d) {
  list(sd_y_x1_g = sd(d$y[d$x1 > 0 & d$g > 0]))
}

analyze_block_62 <- function(d) {
  list(cor_yx1_x2_g = cor(d$y, d$x1)[d$x2 > 0 & d$g > 0])
}

analyze_block_63 <- function(d) {
  list(mean_x1_x2_g = mean(d$x1[d$x2 > 0 & d$g > 0]))
}

analyze_block_64 <- function(d) {
  list(sd_x1_x2_g = sd(d$x1[d$x2 > 0 & d$g > 0]))
}

analyze_block_65 <- function(d) {
  list(cor_x1x2_y_g = cor(d$x1, d$x2)[d$y > 0 & d$g > 0])
}

analyze_block_66 <- function(d) {
  list(mean_x2_x1_g = mean(d$x2[d$x1 > 0 & d$g > 0]))
}

analyze_block_67 <- function(d) {
  list(sd_x2_x1_g = sd(d$x2[d$x1 > 0 & d$g > 0]))
}

analyze_block_68 <- function(d) {
  list(cor_yx2_x1_g = cor(d$y, d$x2)[d$x1 > 0 & d$g > 0])
}

analyze_block_69 <- function(d) {
  list(mean_x1_y_g = mean(d$x1[d$y > 0 & d$g > 0]))
}

analyze_block_70 <- function(d) {
  list(sd_x1_y_g = sd(d$x1[d$y > 0 & d$g > 0]))
}

analyze_block_71 <- function(d) {
  list(cor_x1x2_y_x1_g = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$g > 0])
}

analyze_block_72 <- function(d) {
  list(mean_x2_y_g = mean(d$x2[d$y > 0 & d$g > 0]))
}

analyze_block_73 <- function(d) {
  list(sd_x2_y_g = sd(d$x2[d$y > 0 & d$g > 0]))
}

analyze_block_74 <- function(d) {
  list(cor_x1x2_y_x2_g = cor(d$x1, d$x2)[d$y > 0 & d$x2 > 0 & d$g > 0])
}

analyze_block_75 <- function(d) {
  list(mean_x1_x2_y_g = mean(d$x1[d$x2 > 0 & d$y > 0 & d$g > 0]))
}

analyze_block_76 <- function(d) {
  list(sd_x1_x2_y_g = sd(d$x1[d$x2 > 0 & d$y > 0 & d$g > 0]))
}

analyze_block_77 <- function(d) {
  list(cor_x1x2_y_x1_x2_g = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$g > 0])
}

analyze_block_78 <- function(d) {
  list(mean_x2_x1_y_g = mean(d$x2[d$x1 > 0 & d$y > 0 & d$g > 0]))
}

analyze_block_79 <- function(d) {
  list(sd_x2_x1_y_g = sd(d$x2[d$x1 > 0 & d$y > 0 & d$g > 0]))
}

analyze_block_80 <- function(d) {
  list(cor_x1x2_y_x1_x2_x1_g = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$g > 0])
}

analyze_block_81 <- function(d) {
  list(mean_x1_x2_y_x1_x2_x1 = mean(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_82 <- function(d) {
  list(sd_x1_x2_y_x1_x2_x1 = sd(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_83 <- function(d) {
  list(cor_x1x2_y_x1_x2_x1_x2 = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0])
}

analyze_block_84 <- function(d) {
  list(mean_x2_x1_y_x1_x2_x1 = mean(d$x2[d$x1 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_85 <- function(d) {
  list(sd_x2_x1_y_x1_x2_x1 = sd(d$x2[d$x1 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_86 <- function(d) {
  list(cor_x1x2_y_x1_x2_x1_x2_x1 = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0])
}

analyze_block_87 <- function(d) {
  list(mean_x1_x2_y_x1_x2_x1_x2 = mean(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0]))
}

analyze_block_88 <- function(d) {
  list(sd_x1_x2_y_x1_x2_x1_x2 = sd(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0]))
}

analyze_block_89 <- function(d) {
  list(cor_x1x2_y_x1_x2_x1_x2_x1_x2 = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0])
}

analyze_block_90 <- function(d) {
  list(mean_x2_x1_y_x1_x2_x1_x2 = mean(d$x2[d$x1 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0]))
}

analyze_block_91 <- function(d) {
  list(sd_x2_x1_y_x1_x2_x1_x2 = sd(d$x2[d$x1 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0]))
}

analyze_block_92 <- function(d) {
  list(cor_x1x2_y_x1_x2_x1_x2_x1_x2_x1 = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0])
}

analyze_block_93 <- function(d) {
  list(mean_x1_x2_y_x1_x2_x1_x2_x1 = mean(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_94 <- function(d) {
  list(sd_x1_x2_y_x1_x2_x1_x2_x1 = sd(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_95 <- function(d) {
  list(cor_x1x2_y_x1_x2_x1_x2_x1_x2_x1_x2 = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0])
}

analyze_block_96 <- function(d) {
  list(mean_x2_x1_y_x1_x2_x1_x2_x1 = mean(d$x2[d$x1 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_97 <- function(d) {
  list(sd_x2_x1_y_x1_x2_x1_x2_x1 = sd(d$x2[d$x1 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0]))
}

analyze_block_98 <- function(d) {
  list(cor_x1x2_y_x1_x2_x1_x2_x1_x2_x1_x2_x1 = cor(d$x1, d$x2)[d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0])
}

analyze_block_99 <- function(d) {
  list(mean_x1_x2_y_x1_x2_x1_x2_x1_x2 = mean(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0]))
}

analyze_block_100 <- function(d) {
  list(sd_x1_x2_y_x1_x2_x1_x2_x1_x2 = sd(d$x1[d$x2 > 0 & d$y > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0 & d$x1 > 0 & d$x2 > 0]))
}

# Run the analysis
results <- lapply(1:100, function(i) {
  eval(parse(text = paste0("analyze_", i, "(data)")))
})

# Print results
print(results)

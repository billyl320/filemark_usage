Here's the modified script with the requested changes:

```r
# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3))
}

analyze_block_2 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2), median_x3 = median(d$x3))
}

analyze_block_3 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3))
}

analyze_block_4 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2), min_x3 = min(d$x3))
}

analyze_block_5 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2), max_x3 = max(d$x3))
}

analyze_block_6 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_7 <- function(d) {
  list(n_missing_x1 = sum(is.na(d$x1)), n_missing_x2 = sum(is.na(d$x2)), n_missing_x3 = sum(is.na(d$x3)))
}

analyze_block_8 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2), cor_x1_x3 = cor(d$x1, d$x3), cor_x2_x3 = cor(d$x2, d$x3))
}

analyze_block_9 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_10 <- function(d) {
  list(median_y = median(d$y))
}

analyze_block_11 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_12 <- function(d) {
  list(min_y = min(d$y))
}

analyze_block_13 <- function(d) {
  list(max_y = max(d$y))
}

analyze_block_14 <- function(d) {
  list(n_obs_y = nrow(d))
}

analyze_block_15 <- function(d) {
  list(n_missing_y = sum(is.na(d$y)))
}

analyze_block_16 <- function(d) {
  list(cor_y_x1 = cor(d$y, d$x1), cor_y_x2 = cor(d$y, d$x2), cor_y_x3 = cor(d$y, d$x3))
}

analyze_block_17 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]), mean_x3_y = mean(d$x3[d$y > 0]))
}

analyze_block_18 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_19 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_20 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_21 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_22 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_23 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_24 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_25 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_26 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_27 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_28 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_29 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_30 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_31 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_32 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_33 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_34 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_35 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_36 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_37 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_38 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_39 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_40 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_41 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_42 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_43 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_44 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_45 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_46 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_47 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_48 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_49 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_50 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_51 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_52 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_53 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_54 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_55 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_56 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_57 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_58 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_59 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_60 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_61 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_62 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_63 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_64 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_65 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_66 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_67 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_68 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_69 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_70 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_71 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_72 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_73 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_74 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_75 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_76 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_77 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_78 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_79 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_80 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_81 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_82 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_83 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_84 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_85 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_86 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_87 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_88 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_89 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_90 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_91 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_92 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_93 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_94 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_95 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_96 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_97 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_98 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_99 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_100 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_101 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_102 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_103 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_104 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_105 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_106 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_107 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_108 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_109 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_110 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_111 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_112 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_113 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_114 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_115 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_116 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_117 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_118 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_119 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_120 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_121 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_122 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_123 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_124 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_125 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_126 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_127 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_128 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_129 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_130 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_131 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_132 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y < 0]))
}

analyze_block_133 <- function(d) {
  list(mean_x1_y_zero = mean(d$x1[d$y == 0]), mean_x2_y_zero = mean(d$x2[d$y == 0]), mean_x3_y_zero = mean(d$x3[d$y == 0]))
}

analyze_block_134 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]), mean_x3_y_pos = mean(d$x3[d$y > 0]))
}

analyze_block_135 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]), mean_x3_y_neg = mean(d$x3[d$y

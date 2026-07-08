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
  list(n = nrow(d))
}

analyze_block_5 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_7 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}

analyze_block_8 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}

analyze_block_9 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 + d$x2))
}

analyze_block_10 <- function(d) {
  list(sd_x1_x2 = sd(d$x1 + d$x2))
}

analyze_block_11 <- function(d) {
  list(cor_x1_x2_y = cor(d$x1 + d$x2, d$y))
}

analyze_block_12 <- function(d) {
  list(mean_x1_x2_y = mean(d$x1 + d$x2 + d$y))
}

analyze_block_13 <- function(d) {
  list(sd_x1_x2_y = sd(d$x1 + d$x2 + d$y))
}

analyze_block_14 <- function(d) {
  list(cor_x1_x2_x3 = cor(d$x1, d$x2, use = "complete.obs"))
}

analyze_block_15 <- function(d) {
  list(cor_x1_y_x2 = cor(d$x1, d$y, use = "complete.obs"))
}

analyze_block_16 <- function(d) {
  list(cor_x2_y_x1 = cor(d$x2, d$y, use = "complete.obs"))
}

analyze_block_17 <- function(d) {
  list(mean_x1_x2_x3 = mean(d$x1 + d$x2 + d$x3))
}

analyze_block_18 <- function(d) {
  list(sd_x1_x2_x3 = sd(d$x1 + d$x2 + d$x3))
}

analyze_block_19 <- function(d) {
  list(cor_x1_x2_x3_y = cor(d$x1 + d$x2 + d$x3, d$y))
}

analyze_block_20 <- function(d) {
  list(mean_x1_x2_x3_y = mean(d$x1 + d$x2 + d$x3 + d$y))
}

analyze_block_21 <- function(d) {
  list(sd_x1_x2_x3_y = sd(d$x1 + d$x2 + d$x3 + d$y))
}

analyze_block_22 <- function(d) {
  list(cor_x1_x2_x3_y_x4 = cor(d$x1 + d$x2 + d$x3, d$y, use = "complete.obs"))
}

analyze_block_23 <- function(d) {
  list(mean_x1_x2_x3_x4 = mean(d$x1 + d$x2 + d$x3 + d$x4))
}

analyze_block_24 <- function(d) {
  list(sd_x1_x2_x3_x4 = sd(d$x1 + d$x2 + d$x3 + d$x4))
}

analyze_block_25 <- function(d) {
  list(cor_x1_x2_x3_x4_y = cor(d$x1 + d$x2 + d$x3 + d$x4, d$y))
}

analyze_block_26 <- function(d) {
  list(mean_x1_x2_x3_x4_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$y))
}

analyze_block_27 <- function(d) {
  list(sd_x1_x2_x3_x4_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$y))
}

analyze_block_28 <- function(d) {
  list(cor_x1_x2_x3_x4_y_x5 = cor(d$x1 + d$x2 + d$x3 + d$x4, d$y, use = "complete.obs"))
}

analyze_block_29 <- function(d) {
  list(mean_x1_x2_x3_x4_x5 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5))
}

analyze_block_30 <- function(d) {
  list(sd_x1_x2_x3_x4_x5 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5))
}

analyze_block_31 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5, d$y))
}

analyze_block_32 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$y))
}

analyze_block_33 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$y))
}

analyze_block_34 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_y_x6 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5, d$y, use = "complete.obs"))
}

analyze_block_35 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6))
}

analyze_block_36 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6))
}

analyze_block_37 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6, d$y))
}

analyze_block_38 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$y))
}

analyze_block_39 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$y))
}

analyze_block_40 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_y_x7 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6, d$y, use = "complete.obs"))
}

analyze_block_41 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7))
}

analyze_block_42 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7))
}

analyze_block_43 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7, d$y))
}

analyze_block_44 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$y))
}

analyze_block_45 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$y))
}

analyze_block_46 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_y_x8 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7, d$y, use = "complete.obs"))
}

analyze_block_47 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8))
}

analyze_block_48 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8))
}

analyze_block_49 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8, d$y))
}

analyze_block_50 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$y))
}

analyze_block_51 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$y))
}

analyze_block_52 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_y_x9 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8, d$y, use = "complete.obs"))
}

analyze_block_53 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9))
}

analyze_block_54 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9))
}

analyze_block_55 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9, d$y))
}

analyze_block_56 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$y))
}

analyze_block_57 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$y))
}

analyze_block_58 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_y_x10 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9, d$y, use = "complete.obs"))
}

analyze_block_59 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10))
}

analyze_block_60 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10))
}

analyze_block_61 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10, d$y))
}

analyze_block_62 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$y))
}

analyze_block_63 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$y))
}

analyze_block_64 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_y_x11 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10, d$y, use = "complete.obs"))
}

analyze_block_65 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11))
}

analyze_block_66 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11))
}

analyze_block_67 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11, d$y))
}

analyze_block_68 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$y))
}

analyze_block_69 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$y))
}

analyze_block_70 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_y_x12 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11, d$y, use = "complete.obs"))
}

analyze_block_71 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12))
}

analyze_block_72 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12))
}

analyze_block_73 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12, d$y))
}

analyze_block_74 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$y))
}

analyze_block_75 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$y))
}

analyze_block_76 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_y_x13 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12, d$y, use = "complete.obs"))
}

analyze_block_77 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13))
}

analyze_block_78 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13))
}

analyze_block_79 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13, d$y))
}

analyze_block_80 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$y))
}

analyze_block_81 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$y))
}

analyze_block_82 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_y_x14 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13, d$y, use = "complete.obs"))
}

analyze_block_83 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14))
}

analyze_block_84 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14))
}

analyze_block_85 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14, d$y))
}

analyze_block_86 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$y))
}

analyze_block_87 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$y))
}

analyze_block_88 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_y_x15 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14, d$y, use = "complete.obs"))
}

analyze_block_89 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15))
}

analyze_block_90 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15))
}

analyze_block_91 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15, d$y))
}

analyze_block_92 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$y))
}

analyze_block_93 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$y))
}

analyze_block_94 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_y_x16 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15, d$y, use = "complete.obs"))
}

analyze_block_95 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16))
}

analyze_block_96 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16))
}

analyze_block_97 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16, d$y))
}

analyze_block_98 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$y))
}

analyze_block_99 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$y))
}

analyze_block_100 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_y_x17 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16, d$y, use = "complete.obs"))
}

analyze_block_101 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_x17 = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$x17))
}

analyze_block_102 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_x17 = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$x17))
}

analyze_block_103 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_x17_y = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$x17, d$y))
}

analyze_block_104 <- function(d) {
  list(mean_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_x17_y = mean(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$x17 + d$y))
}

analyze_block_105 <- function(d) {
  list(sd_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_x17_y = sd(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$x17 + d$y))
}

analyze_block_106 <- function(d) {
  list(cor_x1_x2_x3_x4_x5_x6_x7_x8_x9_x10_x11_x12_x13_x14_x15_x16_x17_y_x18 = cor(d$x1 + d$x2 + d$x3 + d$x4 + d$x5 + d$x6 + d$x7 + d$x8 + d$x9 + d$x10 + d$x11 + d$x12 + d$x13 + d$x14 + d$x15 + d$x16 + d$x17, d$y, use = "complete.obs"))
}

analyze_block_107 <- function

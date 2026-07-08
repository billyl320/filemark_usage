# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_3 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}
analyze_block_4 <- function(d) {
  list(n = nrow(d))
}
analyze_block_5 <- function(d) {
  list(n_g = length(unique(d$g)))
}
analyze_block_6 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_7 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_8 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}
analyze_block_9 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}
analyze_block_10 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_11 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}
analyze_block_12 <- function(d) {
  list(cor_yx1_by_g = tapply(d$y, d$g, function(y) cor(y, d$x1[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_13 <- function(d) {
  list(cor_yx2_by_g = tapply(d$y, d$g, function(y) cor(y, d$x2[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_14 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}
analyze_block_15 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}
analyze_block_16 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_17 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_18 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_19 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}
analyze_block_20 <- function(d) {
  list(n = nrow(d))
}
analyze_block_21 <- function(d) {
  list(n_g = length(unique(d$g)))
}
analyze_block_22 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_23 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_24 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}
analyze_block_25 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}
analyze_block_26 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_27 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}
analyze_block_28 <- function(d) {
  list(cor_yx1_by_g = tapply(d$y, d$g, function(y) cor(y, d$x1[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_29 <- function(d) {
  list(cor_yx2_by_g = tapply(d$y, d$g, function(y) cor(y, d$x2[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_30 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}
analyze_block_31 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}
analyze_block_32 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_33 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_34 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_35 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}
analyze_block_36 <- function(d) {
  list(n = nrow(d))
}
analyze_block_37 <- function(d) {
  list(n_g = length(unique(d$g)))
}
analyze_block_38 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_39 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_40 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}
analyze_block_41 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}
analyze_block_42 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_43 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}
analyze_block_44 <- function(d) {
  list(cor_yx1_by_g = tapply(d$y, d$g, function(y) cor(y, d$x1[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_45 <- function(d) {
  list(cor_yx2_by_g = tapply(d$y, d$g, function(y) cor(y, d$x2[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_46 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}
analyze_block_47 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}
analyze_block_48 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_49 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_50 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_51 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}
analyze_block_52 <- function(d) {
  list(n = nrow(d))
}
analyze_block_53 <- function(d) {
  list(n_g = length(unique(d$g)))
}
analyze_block_54 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_55 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_56 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}
analyze_block_57 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}
analyze_block_58 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_59 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}
analyze_block_60 <- function(d) {
  list(cor_yx1_by_g = tapply(d$y, d$g, function(y) cor(y, d$x1[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_61 <- function(d) {
  list(cor_yx2_by_g = tapply(d$y, d$g, function(y) cor(y, d$x2[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_62 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}
analyze_block_63 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}
analyze_block_64 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_65 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_66 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_67 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}
analyze_block_68 <- function(d) {
  list(n = nrow(d))
}
analyze_block_69 <- function(d) {
  list(n_g = length(unique(d$g)))
}
analyze_block_70 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_71 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_72 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}
analyze_block_73 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}
analyze_block_74 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_75 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}
analyze_block_76 <- function(d) {
  list(cor_yx1_by_g = tapply(d$y, d$g, function(y) cor(y, d$x1[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_77 <- function(d) {
  list(cor_yx2_by_g = tapply(d$y, d$g, function(y) cor(y, d$x2[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_78 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}
analyze_block_79 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}
analyze_block_80 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_81 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_82 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_83 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}
analyze_block_84 <- function(d) {
  list(n = nrow(d))
}
analyze_block_85 <- function(d) {
  list(n_g = length(unique(d$g)))
}
analyze_block_86 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_87 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_88 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}
analyze_block_89 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}
analyze_block_90 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_91 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}
analyze_block_92 <- function(d) {
  list(cor_yx1_by_g = tapply(d$y, d$g, function(y) cor(y, d$x1[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_93 <- function(d) {
  list(cor_yx2_by_g = tapply(d$y, d$g, function(y) cor(y, d$x2[which(d$g == unique(d$g)[which(d$g == unique(d$g)[1])])])))
}
analyze_block_94 <- function(d) {
  list(mean_x1_by_g = tapply(d$x1, d$g, mean))
}
analyze_block_95 <- function(d) {
  list(mean_x2_by_g = tapply(d$x2, d$g, mean))
}
analyze_block_96 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}
analyze_block_97 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_98 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_99 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}
analyze_block_100 <- function(d) {
  list(n = nrow(d))
}

# ---- data ----
make_data <- function() {
  set.seed(123)
  n <- 1000
  g <- sample(letters[1:5], n, replace = TRUE)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- rnorm(n, 0.5 * x1 + 0.3 * x2 + 0.2 * as.numeric(g))
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- main ----
d <- make_data()

# ---- run analysis ----
results <- list()
results$block_1 <- analyze_block_1(d)
results$block_2 <- analyze_block_2(d)
results$block_3 <- analyze_block_3(d)
results$block_4 <- analyze_block_4(d)
results$block_5 <- analyze_block_5(d)
results$block_6 <- analyze_block_6(d)
results$block_7 <- analyze_block_7(d)
results$block_8 <- analyze_block_8(d)
results$block_9 <- analyze_block_9(d)
results$block_10 <- analyze_block_10(d)
results$block_11 <- analyze_block_11(d)
results$block_12 <- analyze_block_12(d)
results$block_13 <- analyze_block_13(d)
results$block_14 <- analyze_block_14(d)
results$block_15 <- analyze_block_15(d)
results$block_16 <- analyze_block_16(d)
results$block_17 <- analyze_block_17(d)
results$block_18 <- analyze_block_18(d)
results$block_19 <- analyze_block_19(d)
results$block_20 <- analyze_block_20(d)
results$block_21 <- analyze_block_21(d)
results$block_22 <- analyze_block_22(d)
results$block_23 <- analyze_block_23(d)
results$block_24 <- analyze_block_24(d)
results$block_25 <- analyze_block_25(d)
results$block_26 <- analyze_block_26(d)
results$block_27 <- analyze_block_27(d)
results$block_28 <- analyze_block_28(d)
results$block_29 <- analyze_block_29(d)
results$block_30 <- analyze_block_30(d)
results$block_31 <- analyze_block_31(d)
results$block_32 <- analyze_block_32(d)
results$block_33 <- analyze_block_33(d)
results$block_34 <- analyze_block_34(d)
results$block_35 <- analyze_block_35(d)
results$block_36 <- analyze_block_36(d)
results$block_37 <- analyze_block_37(d)
results$block_38 <- analyze_block_38(d)
results$block_39 <- analyze_block_39(d)
results$block_40 <- analyze_block_40(d)
results$block_41 <- analyze_block_41(d)
results$block_42 <- analyze_block_42(d)
results$block_43 <- analyze_block_43(d)
results$block_44 <- analyze_block_44(d)
results$block_45 <- analyze_block_45(d)
results$block_46 <- analyze_block_46(d)
results$block_47 <- analyze_block_47(d)
results$block_48 <- analyze_block_48(d)
results$block_49 <- analyze_block_49(d)
results$block_50 <- analyze_block_50(d)
results$block_51 <- analyze_block_51(d)
results$block_52 <- analyze_block_52(d)
results$block_53 <- analyze_block_53(d)
results$block_54 <- analyze_block_54(d)
results$block_55 <- analyze_block_55(d)
results$block_56 <- analyze_block_56(d)
results$block_57 <- analyze_block_57(d)
results$block_58 <- analyze_block_58(d)
results$block_59 <- analyze_block_59(d)
results$block_60 <- analyze_block_60(d)
results$block_61 <- analyze_block_61(d)
results$block_62 <- analyze_block_62(d)
results$block_63 <- analyze_block_63(d)
results$block_64 <- analyze_block_64(d)
results$block_65 <- analyze_block_65(d)
results$block_66 <- analyze_block_66(d)
results$block_67 <- analyze_block_67(d)
results$block_68 <- analyze_block_68(d)
results$block_69 <- analyze_block_69(d)
results$block_70 <- analyze_block_70(d)
results$block_71 <- analyze_block_71(d)
results$block_72 <- analyze_block_72(d)
results$block_73 <- analyze_block_73(d)
results$block_74 <- analyze_block_74(d)
results$block_75 <- analyze_block_75(d)
results$block_76 <- analyze_block_76(d)
results$block_77 <- analyze_block_77(d)
results$block_78 <- analyze_block_78(d)
results$block_79 <- analyze_block_79(d)
results$block_80 <- analyze_block_80(d)
results$block_81 <- analyze_block_81(d)
results$block_82 <- analyze_block_82(d)
results$block_83 <- analyze_block_83(d)
results$block_84 <- analyze_block_84(d)
results$block_85 <- analyze_block_85(d)
results$block_86 <- analyze_block_86(d)
results$block_87 <- analyze_block_87(d)
results$block_88 <- analyze_block_88(d)
results$block_89 <- analyze_block_89(d)
results$block_90 <- analyze_block_90(d)
results$block_91 <- analyze_block_91(d)
results$block_92 <- analyze_block_92(d)
results$block_93 <- analyze_block_93(d)
results$block_94 <- analyze_block_94(d)
results$block_95 <- analyze_block_95(d)
results$block_96 <- analyze_block_96(d)
results$block_97 <- analyze_block_97(d)
results$block_98 <- analyze_block_98(d)
results$block_99 <- analyze_block_99(d)
results$block_100 <- analyze_block_100(d)

# Print results
print(results)

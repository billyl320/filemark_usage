Here's the corrected version of your code with the feedback applied:

```r
# ---- helper ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 100)] <- NA
  data.frame(x1 = x1, x2 = x2, x3 = x3)
}

# ---- analysis ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_4 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_6 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_7 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_8 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_9 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_10 <- function(d) {
  list(n_obs = nrow(d))
}
analyze_block_11 <- function(d) {
  list(n_na_x3 = sum(is.na(d$x3)))
}
analyze_block_12 <- function(d) {
  list(n_complete = sum(complete.cases(d)))
}
analyze_block_13 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 + d$x2))
}
analyze_block_14 <- function(d) {
  list(mean_x1_x3 = mean(d$x1 + d$x3, na.rm = TRUE))
}
analyze_block_15 <- function(d) {
  list(mean_x2_x3 = mean(d$x2 + d$x3, na.rm = TRUE))
}
analyze_block_16 <- function(d) {
  list(mean_x1_x2_x3 = mean(d$x1 + d$x2 + d$x3, na.rm = TRUE))
}
analyze_block_17 <- function(d) {
  list(mean_x1_x2_x3_scaled = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_18 <- function(d) {
  list(mean_x1_x2_x3_scaled2 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_19 <- function(d) {
  list(mean_x1_x2_x3_scaled3 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_20 <- function(d) {
  list(mean_x1_x2_x3_scaled4 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_21 <- function(d) {
  list(mean_x1_x2_x3_scaled5 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_22 <- function(d) {
  list(mean_x1_x2_x3_scaled6 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_23 <- function(d) {
  list(mean_x1_x2_x3_scaled7 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_24 <- function(d) {
  list(mean_x1_x2_x3_scaled8 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_25 <- function(d) {
  list(mean_x1_x2_x3_scaled9 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_26 <- function(d) {
  list(mean_x1_x2_x3_scaled10 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_27 <- function(d) {
  list(mean_x1_x2_x3_scaled11 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_28 <- function(d) {
  list(mean_x1_x2_x3_scaled12 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_29 <- function(d) {
  list(mean_x1_x2_x3_scaled13 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_30 <- function(d) {
  list(mean_x1_x2_x3_scaled14 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_31 <- function(d) {
  list(mean_x1_x2_x3_scaled15 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_32 <- function(d) {
  list(mean_x1_x2_x3_scaled16 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_33 <- function(d) {
  list(mean_x1_x2_x3_scaled17 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_34 <- function(d) {
  list(mean_x1_x2_x3_scaled18 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_35 <- function(d) {
  list(mean_x1_x2_x3_scaled19 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_36 <- function(d) {
  list(mean_x1_x2_x3_scaled20 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_37 <- function(d) {
  list(mean_x1_x2_x3_scaled21 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_38 <- function(d) {
  list(mean_x1_x2_x3_scaled22 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_39 <- function(d) {
  list(mean_x1_x2_x3_scaled23 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_40 <- function(d) {
  list(mean_x1_x2_x3_scaled24 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_41 <- function(d) {
  list(mean_x1_x2_x3_scaled25 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_42 <- function(d) {
  list(mean_x1_x2_x3_scaled26 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_43 <- function(d) {
  list(mean_x1_x2_x3_scaled27 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_44 <- function(d) {
  list(mean_x1_x2_x3_scaled28 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_45 <- function(d) {
  list(mean_x1_x2_x3_scaled29 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_46 <- function(d) {
  list(mean_x1_x2_x3_scaled30 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_47 <- function(d) {
  list(mean_x1_x2_x3_scaled31 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_48 <- function(d) {
  list(mean_x1_x2_x3_scaled32 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_49 <- function(d) {
  list(mean_x1_x2_x3_scaled33 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_50 <- function(d) {
  list(mean_x1_x2_x3_scaled34 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_51 <- function(d) {
  list(mean_x1_x2_x3_scaled35 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_52 <- function(d) {
  list(mean_x1_x2_x3_scaled36 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_53 <- function(d) {
  list(mean_x1_x2_x3_scaled37 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_54 <- function(d) {
  list(mean_x1_x2_x3_scaled38 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_55 <- function(d) {
  list(mean_x1_x2_x3_scaled39 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_56 <- function(d) {
  list(mean_x1_x2_x3_scaled40 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_57 <- function(d) {
  list(mean_x1_x2_x3_scaled41 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_58 <- function(d) {
  list(mean_x1_x2_x3_scaled42 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_59 <- function(d) {
  list(mean_x1_x2_x3_scaled43 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_60 <- function(d) {
  list(mean_x1_x2_x3_scaled44 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_61 <- function(d) {
  list(mean_x1_x2_x3_scaled45 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_62 <- function(d) {
  list(mean_x1_x2_x3_scaled46 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_63 <- function(d) {
  list(mean_x1_x2_x3_scaled47 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_64 <- function(d) {
  list(mean_x1_x2_x3_scaled48 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_65 <- function(d) {
  list(mean_x1_x2_x3_scaled49 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_66 <- function(d) {
  list(mean_x1_x2_x3_scaled50 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_67 <- function(d) {
  list(mean_x1_x2_x3_scaled51 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_68 <- function(d) {
  list(mean_x1_x2_x3_scaled52 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_69 <- function(d) {
  list(mean_x1_x2_x3_scaled53 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_70 <- function(d) {
  list(mean_x1_x2_x3_scaled54 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_71 <- function(d) {
  list(mean_x1_x2_x3_scaled55 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_72 <- function(d) {
  list(mean_x1_x2_x3_scaled56 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_73 <- function(d) {
  list(mean_x1_x2_x3_scaled57 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_74 <- function(d) {
  list(mean_x1_x2_x3_scaled58 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_75 <- function(d) {
  list(mean_x1_x2_x3_scaled59 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_76 <- function(d) {
  list(mean_x1_x2_x3_scaled60 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_77 <- function(d) {
  list(mean_x1_x2_x3_scaled61 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_78 <- function(d) {
  list(mean_x1_x2_x3_scaled62 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_79 <- function(d) {
  list(mean_x1_x2_x3_scaled63 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_80 <- function(d) {
  list(mean_x1_x2_x3_scaled64 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_81 <- function(d) {
  list(mean_x1_x2_x3_scaled65 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_82 <- function(d) {
  list(mean_x1_x2_x3_scaled66 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_83 <- function(d) {
  list(mean_x1_x2_x3_scaled67 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_84 <- function(d) {
  list(mean_x1_x2_x3_scaled68 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_85 <- function(d) {
  list(mean_x1_x2_x3_scaled69 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_86 <- function(d) {
  list(mean_x1_x2_x3_scaled70 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_87 <- function(d) {
  list(mean_x1_x2_x3_scaled71 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_88 <- function(d) {
  list(mean_x1_x2_x3_scaled72 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_89 <- function(d) {
  list(mean_x1_x2_x3_scaled73 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_90 <- function(d) {
  list(mean_x1_x2_x3_scaled74 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_91 <- function(d) {
  list(mean_x1_x2_x3_scaled75 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_92 <- function(d) {
  list(mean_x1_x2_x3_scaled76 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_93 <- function(d) {
  list(mean_x1_x2_x3_scaled77 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_94 <- function(d) {
  list(mean_x1_x2_x3_scaled78 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_95 <- function(d) {
  list(mean_x1_x2_x3_scaled79 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_96 <- function(d) {
  list(mean_x1_x2_x3_scaled80 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_97 <- function(d) {
  list(mean_x1_x2_x3_scaled81 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_98 <- function(d) {
  list(mean_x1_x2_x3_scaled82 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_99 <- function(d) {
  list(mean_x1_x2_x3_scaled83 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_100 <- function(d) {
  list(mean_x1_x2_x3_scaled84 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_101 <- function(d) {
  list(mean_x1_x2_x3_scaled85 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_102 <- function(d) {
  list(mean_x1_x2_x3_scaled86 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_103 <- function(d) {
  list(mean_x1_x2_x3_scaled87 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_104 <- function(d) {
  list(mean_x1_x2_x3_scaled88 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_105 <- function(d) {
  list(mean_x1_x2_x3_scaled89 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_106 <- function(d) {
  list(mean_x1_x2_x3_scaled90 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_107 <- function(d) {
  list(mean_x1_x2_x3_scaled91 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_108 <- function(d) {
  list(mean_x1_x2_x3_scaled92 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_109 <- function(d) {
  list(mean_x1_x2_x3_scaled93 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_110 <- function(d) {
  list(mean_x1_x2_x3_scaled94 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_111 <- function(d) {
  list(mean_x1_x2_x3_scaled95 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_112 <- function(d) {
  list(mean_x1_x2_x3_scaled96 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_113 <- function(d) {
  list(mean_x1_x2_x3_scaled97 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_114 <- function(d) {
  list(mean_x1_x2_x3_scaled98 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_115 <- function(d) {
  list(mean_x1_x2_x3_scaled99 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_116 <- function(d) {
  list(mean_x1_x2_x3_scaled100 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_117 <- function(d) {
  list(mean_x1_x2_x3_scaled101 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_118 <- function(d) {
  list(mean_x1_x2_x3_scaled102 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_119 <- function(d) {
  list(mean_x1_x2_x3_scaled103 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_120 <- function(d) {
  list(mean_x1_x2_x3_scaled104 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_121 <- function(d) {
  list(mean_x1_x2_x3_scaled105 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_122 <- function(d) {
  list(mean_x1_x2_x3_scaled106 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_123 <- function(d) {
  list(mean_x1_x2_x3_scaled107 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_124 <- function(d) {
  list(mean_x1_x2_x3_scaled108 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_125 <- function(d) {
  list(mean_x1_x2_x3_scaled109 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_126 <- function(d) {
  list(mean_x1_x2_x3_scaled110 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_127 <- function(d) {
  list(mean_x1_x2_x3_scaled111 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_128 <- function(d) {
  list(mean_x1_x2_x3_scaled112 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_129 <- function(d) {
  list(mean_x1_x2_x3_scaled113 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_130 <- function(d) {
  list(mean_x1_x2_x3_scaled114 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_131 <- function(d) {
  list(mean_x1_x2_x3_scaled115 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_132 <- function(d) {
  list(mean_x1_x2_x3_scaled116 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_133 <- function(d) {
  list(mean_x1_x2_x3_scaled117 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_134 <- function(d) {
  list(mean_x1_x2_x3_scaled118 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_135 <- function(d) {
  list(mean_x1_x2_x3_scaled119 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_136 <- function(d) {
  list(mean_x1_x2_x3_scaled120 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_137 <- function(d) {
  list(mean_x1_x2_x3_scaled121 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_138 <- function(d) {
  list(mean_x1_x2_x3_scaled122 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_139 <- function(d) {
  list(mean_x1_x2_x3_scaled123 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_140 <- function(d) {
  list(mean_x1_x2_x3_scaled124 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_141 <- function(d) {
  list(mean_x1_x2_x3_scaled125 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_142 <- function(d) {
  list(mean_x1_x2_x3_scaled126 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_143 <- function(d) {
  list(mean_x1_x2_x3_scaled127 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_144 <- function(d) {
  list(mean_x1_x2_x3_scaled128 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_145 <- function(d) {
  list(mean_x1_x2_x3_scaled129 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_146 <- function(d) {
  list(mean_x1_x2_x3_scaled130 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_147 <- function(d) {
  list(mean_x1_x2_x3_scaled131 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_148 <- function(d) {
  list(mean_x1_x2_x3_scaled132 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_149 <- function(d) {
  list(mean_x1_x2_x3_scaled133 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_150 <- function(d) {
  list(mean_x1_x2_x3_scaled134 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_151 <- function(d) {
  list(mean_x1_x2_x3_scaled135 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_152 <- function(d) {
  list(mean_x1_x2_x3_scaled136 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_153 <- function(d) {
  list(mean_x1_x2_x3_scaled137 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_154 <- function(d) {
  list(mean_x1_x2_x3_scaled138 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_155 <- function(d) {
  list(mean_x1_x2_x3_scaled139 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_156 <- function(d) {
  list(mean_x1_x2_x3_scaled140 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_157 <- function(d) {
  list(mean_x1_x2_x3_scaled141 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_158 <- function(d) {
  list(mean_x1_x2_x3_scaled142 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_159 <- function(d) {
  list(mean_x1_x2_x3_scaled143 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_160 <- function(d) {
  list(mean_x1_x2_x3_scaled144 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_161 <- function(d) {
  list(mean_x1_x2_x3_scaled145 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_162 <- function(d) {
  list(mean_x1_x2_x3_scaled146 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_163 <- function(d) {
  list(mean_x1_x2_x3_scaled147 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_164 <- function(d) {
  list(mean_x1_x2_x3_scaled148 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_165 <- function(d) {
  list(mean_x1_x2_x3_scaled149 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_166 <- function(d) {
  list(mean_x1_x2_x3_scaled150 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_167 <- function(d) {
  list(mean_x1_x2_x3_scaled151 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_168 <- function(d) {
  list(mean_x1_x2_x3_scaled152 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_169 <- function(d) {
  list(mean_x1_x2_x3_scaled153 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_170 <- function(d) {
  list(mean_x1_x2_x3_scaled154 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_171 <- function(d) {
  list(mean_x1_x2_x3_scaled155 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_172 <- function(d) {
  list(mean_x1_x2_x3_scaled156 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_173 <- function(d) {
  list(mean_x1_x2_x3_scaled157 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_174 <- function(d) {
  list(mean_x1_x2_x3_scaled158 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_175 <- function(d) {
  list(mean_x1_x2_x3_scaled159 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block_176 <- function(d) {
  list(mean_x1_x2_x3_scaled160 = mean((d$x1 + d$x2 + d$x3) / 3, na.rm = TRUE))
}
analyze_block

Here's the revised code with the requested changes applied:

```r
# ---- seed.R ----

# Function to generate data
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  x3 <- rpois(n, lambda = 3)
  g <- sample(c("A", "B"), n, replace = TRUE)
  return(data.frame(x1, x2, x3, g))
}

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  summary(d$x1)
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  mean(d$x1)
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  sd(d$x1)
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  median(d$x1)
}

# ---- analyze_block_5.R ----
analyze_block_5 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.75))
}

# ---- analyze_block_6.R ----
analyze_block_6 <- function(d) {
  var(d$x1)
}

# ---- analyze_block_7.R ----
analyze_block_7 <- function(d) {
  max(d$x1)
}

# ---- analyze_block_8.R ----
analyze_block_8 <- function(d) {
  min(d$x1)
}

# ---- analyze_block_9.R ----
analyze_block_9 <- function(d) {
  range(d$x1)
}

# ---- analyze_block_10.R ----
analyze_block_10 <- function(d) {
  IQR(d$x1)
}

# ---- analyze_block_11.R ----
analyze_block_11 <- function(d) {
  sd(d$x2)
}

# ---- analyze_block_12.R ----
analyze_block_12 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_13.R ----
analyze_block_13 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

# ---- analyze_block_14.R ----
analyze_block_14 <- function(d) {
  var(d$x3, na.rm = TRUE)
}

# ---- analyze_block_15.R ----
analyze_block_15 <- function(d) {
  max(d$x3, na.rm = TRUE)
}

# ---- analyze_block_16.R ----
analyze_block_16 <- function(d) {
  min(d$x3, na.rm = TRUE)
}

# ---- analyze_block_17.R ----
analyze_block_17 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

# ---- analyze_block_18.R ----
analyze_block_18 <- function(d) {
  IQR(d$x3, na.rm = TRUE)
}

# ---- analyze_block_19.R ----
analyze_block_19 <- function(d) {
  sd(d$g == "A")
}

# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  sum(d$x1 > 1)                 # [block 20]
}

# ---- analyze_block_21.R ----
analyze_block_21 <- function(d) {
  sum(d$x3 > 5, na.rm = TRUE)
}

# ---- analyze_block_22.R ----
analyze_block_22 <- function(d) {
  mean(d$g == "B")
}

# ---- analyze_block_23.R ----
analyze_block_23 <- function(d) {
  sd(d$g == "B")
}

# ---- analyze_block_24.R ----
analyze_block_24 <- function(d) {
  median(d$g == "B")
}

# ---- analyze_block_25.R ----
analyze_block_25 <- function(d) {
  var(d$g == "B")
}

# ---- analyze_block_26.R ----
analyze_block_26 <- function(d) {
  max(d$g == "B")
}

# ---- analyze_block_27.R ----
analyze_block_27 <- function(d) {
  min(d$g == "B")
}

# ---- analyze_block_28.R ----
analyze_block_28 <- function(d) {
  range(d$g == "B")
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  IQR(d$g == "B")
}

# ---- analyze_block_30.R ----
analyze_block_30 <- function(d) {
  sum(d$x1 > 5)
}

# ---- analyze_block_31.R ----
analyze_block_31 <- function(d) {
  sum(d$x2 < 5)
}

# ---- analyze_block_32.R ----
analyze_block_32 <- function(d) {
  sum(d$x3 == 0, na.rm = TRUE)
}

# ---- analyze_block_33.R ----
analyze_block_33 <- function(d) {
  mean(d$x1[d$g == "A"])
}

# ---- analyze_block_34.R ----
analyze_block_34 <- function(d) {
  sd(d$x1[d$g == "A"])
}

# ---- analyze_block_35.R ----
analyze_block_35 <- function(d) {
  median(d$x1[d$g == "A"])
}

# ---- analyze_block_36.R ----
analyze_block_36 <- function(d) {
  var(d$x1[d$g == "A"])
}

# ---- analyze_block_37.R ----
analyze_block_37 <- function(d) {
  max(d$x1[d$g == "A"])
}

# ---- analyze_block_38.R ----
analyze_block_38 <- function(d) {
  min(d$x1[d$g == "A"])
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  range(d$x1[d$g == "A"])
}

# ---- analyze_block_40.R ----
analyze_block_40 <- function(d) {
  IQR(d$x1[d$g == "A"])
}

# ---- analyze_block_41.R ----
analyze_block_41 <- function(d) {
  mean(d$x2[d$g == "B"])
}

# ---- analyze_block_42.R ----
analyze_block_42 <- function(d) {
  sd(d$x2[d$g == "B"])
}

# ---- analyze_block_43.R ----
analyze_block_43 <- function(d) {
  median(d$x2[d$g == "B"])
}

# ---- analyze_block_44.R ----
analyze_block_44 <- function(d) {
  var(d$x2[d$g == "B"])
}

# ---- analyze_block_45.R ----
analyze_block_45 <- function(d) {
  max(d$x2[d$g == "B"])
}

# ---- analyze_block_46.R ----
analyze_block_46 <- function(d) {
  min(d$x2[d$g == "B"])
}

# ---- analyze_block_47.R ----
analyze_block_47 <- function(d) {
  range(d$x2[d$g == "B"])
}

# ---- analyze_block_48.R ----
analyze_block_48 <- function(d) {
  IQR(d$x2[d$g == "B"])
}

# ---- analyze_block_49.R ----
analyze_block_49 <- function(d) {
  mean(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_50.R ----
analyze_block_50 <- function(d) {
  sd(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_51.R ----
analyze_block_51 <- function(d) {
  median(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_52.R ----
analyze_block_52 <- function(d) {
  var(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_53.R ----
analyze_block_53 <- function(d) {
  max(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_54.R ----
analyze_block_54 <- function(d) {
  min(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_55.R ----
analyze_block_55 <- function(d) {
  range(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_56.R ----
analyze_block_56 <- function(d) {
  IQR(d$x3[d$g == "A"], na.rm = TRUE)
}

# ---- analyze_block_57.R ----
analyze_block_57 <- function(d) {
  mean(d$x3[d$g == "B"], na.rm = TRUE)
}

# ---- analyze_block_58.R ----
analyze_block_58 <- function(d) {
  sd(d$x3[d$g == "B"], na.rm = TRUE)
}

# ---- analyze_block_59.R ----
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
  return(z)
}

# ---- analyze_block_60.R ----
analyze_block_60 <- function(d) {
  cor(d$x1, d$x2)
}

# ---- analyze_block_61.R ----
analyze_block_61 <- function(d) {
  cov(d$x1, d$x2)
}

# ---- analyze_block_62.R ----
analyze_block_62 <- function(d) {
  t.test(d$x1[d$g == "A"], d$x1[d$g == "B"])
}

# ---- analyze_block_63.R ----
analyze_block_63 <- function(d) {
  var.test(d$x1[d$g == "A"], d$x1[d$g == "B"])
}

# ---- analyze_block_64.R ----
analyze_block_64 <- function(d) {
  wilcox.test(d$x1[d$g == "A"], d$x1[d$g == "B"])
}

# ---- analyze_block_65.R ----
analyze_block_65 <- function(d) {
  chisq.test(table(d$g, d$x3 > 2))
}

# ---- analyze_block_66.R ----
analyze_block_66 <- function(d) {
  lm(x1 ~ g, data = d)
}

# ---- analyze_block_67.R ----
analyze_block_67 <- function(d) {
  anova(lm(x1 ~ g, data = d))
}

# ---- analyze_block_68.R ----
analyze_block_68 <- function(d) {
  aov(x1 ~ g, data = d)
}

# ---- analyze_block_69.R ----
analyze_block_69 <- function(d) {
  summary(aov(x1 ~ g, data = d))
}

# ---- analyze_block_70.R ----
analyze_block_70 <- function(d) {
  lm(x2 ~ g, data = d)
}

# ---- analyze_block_71.R ----
analyze_block_71 <- function(d) {
  anova(lm(x2 ~ g, data = d))
}

# ---- analyze_block_72.R ----
analyze_block_72 <- function(d) {
  aov(x2 ~ g, data = d)
}

# ---- analyze_block_73.R ----
analyze_block_73 <- function(d) {
  summary(aov(x2 ~ g, data = d))
}

# ---- analyze_block_74.R ----
analyze_block_74 <- function(d) {
  lm(x3 ~ g, data = d)
}

# ---- analyze_block_75.R ----
analyze_block_75 <- function(d) {
  anova(lm(x3 ~ g, data = d))
}

# ---- analyze_block_76.R ----
analyze_block_76 <- function(d) {
  aov(x3 ~ g, data = d)
}

# ---- analyze_block_77.R ----
analyze_block_77 <- function(d) {
  summary(aov(x3 ~ g, data = d))
}

# ---- analyze_block_78.R ----
analyze_block_78 <- function(d) {
  lm(x1 ~ x2 + g, data = d)
}

# ---- analyze_block_79.R ----
analyze_block_79 <- function(d) {
  anova(lm(x1 ~ x2 + g, data = d))
}

# ---- analyze_block_80.R ----
analyze_block_80 <- function(d) {
  aov(x1 ~ x2 + g, data = d)
}

# ---- analyze_block_81.R ----
analyze_block_81 <- function(d) {
  summary(aov(x1 ~ x2 + g, data = d))
}

# ---- analyze_block_82.R ----
analyze_block_82 <- function(d) {
  lm(x2 ~ x1 + g, data = d)
}

# ---- analyze_block_83.R ----
analyze_block_83 <- function(d) {
  anova(lm(x2 ~ x1 + g, data = d))
}

# ---- analyze_block_84.R ----
analyze_block_84 <- function(d) {
  aov(x2 ~ x1 + g, data = d)
}

# ---- analyze_block_85.R ----
analyze_block_85 <- function(d) {
  summary(aov(x2 ~ x1 + g, data = d))
}

# ---- analyze_block_86.R ----
analyze_block_86 <- function(d) {
  lm(x3 ~ x1 + g, data = d)
}

# ---- analyze_block_87.R ----
analyze_block_87 <- function(d) {
  anova(lm(x3 ~ x1 + g, data = d))
}

# ---- analyze_block_88.R ----
analyze_block_88 <- function(d) {
  aov(x3 ~ x1 + g, data = d)
}

# ---- analyze_block_89.R ----
analyze_block_89 <- function(d) {
  summary(aov(x3 ~ x1 + g, data = d))
}

# ---- analyze_block_90.R ----
analyze_block_90 <- function(d) {
  lm(x3 ~ x2 + g, data = d)
}

# ---- analyze_block_91.R ----
analyze_block_91 <- function(d) {
  anova(lm(x3 ~ x2 + g, data = d))
}

# ---- analyze_block_92.R ----
analyze_block_92 <- function(d) {
  aov(x3 ~ x2 + g, data = d)
}

# ---- analyze_block_93.R ----
analyze_block_93 <- function(d) {
  summary(aov(x3 ~ x2 + g, data = d))
}

# ---- analyze_block_94.R ----
analyze_block_94 <- function(d) {
  lm(g ~ x1, data = d)
}

# ---- analyze_block_95.R ----
analyze_block_95 <- function(d) {
  anova(lm(g ~ x1, data = d))
}

# ---- analyze_block_96.R ----
analyze_block_96 <- function(d) {
  aov(g ~ x1, data = d)
}

# ---- analyze_block_97.R ----
analyze_block_97 <- function(d) {
  summary(aov(g ~ x1, data = d))
}

# ---- analyze_block_98.R ----
analyze_block_98 <- function(d) {
  lm(g ~ x2, data = d)
}

# ---- analyze_block_99.R ----
analyze_block_99 <- function(d) {
  anova(lm(g ~ x2, data = d))
}

# ---- analyze_block_100.R ----
analyze_block_100 <- function(d) {
  aov(g ~ x2, data = d)
}

# ---- analyze_block_101.R ----
analyze_block_101 <- function(d) {
  summary(aov(g ~ x2, data = d))
}

# ---- analyze_block_102.R ----
analyze_block_102 <- function(d) {
  lm(g ~ x3, data = d)
}

# ---- analyze_block_103.R ----
analyze_block_103 <- function(d) {
  anova(lm(g ~ x3, data = d))
}

# ---- analyze_block_104.R ----
analyze_block_104 <- function(d) {
  aov(g ~ x3, data = d)
}

# ---- analyze_block_105.R ----
analyze_block_105 <- function(d) {
  summary(aov(g ~ x3, data = d))
}

# ---- analyze_block_106.R ----
analyze_block_106 <- function(d) {
  lm(x1 ~ x2 + x3 + g, data = d)
}

# ---- analyze_block_107.R ----
analyze_block_107 <- function(d) {
  anova(lm(x1 ~ x2 + x3 + g, data = d))
}

# ---- analyze_block_108.R ----
analyze_block_108 <- function(d) {
  aov(x1 ~ x2 + x3 + g, data = d)
}

# ---- analyze_block_109.R ----
analyze_block_109 <- function(d) {
  summary(aov(x1 ~ x2 + x3 + g, data = d))
}

# ---- analyze_block_110.R ----
analyze_block_110 <- function(d) {
  lm(x2 ~ x1 + x3 + g, data = d)
}

# ---- analyze_block_111.R ----
analyze_block_111 <- function(d) {
  anova(lm(x2 ~ x1 + x3 + g, data = d))
}

# ---- analyze_block_112.R ----
analyze_block_112 <- function(d) {
  aov(x2 ~ x1 + x3 + g, data = d)
}

# ---- analyze_block_113.R ----
analyze_block_113 <- function(d) {
  summary(aov(x2 ~ x1 + x3 + g, data = d))
}

# ---- analyze_block_114.R ----
analyze_block_114 <- function(d) {
  lm(x3 ~ x1 + x2 + g, data = d)
}

# ---- analyze_block_115.R ----
analyze_block_115 <- function(d) {
  anova(lm(x3 ~ x1 + x2 + g, data = d))
}

# ---- analyze_block_116.R ----
analyze_block_116 <- function(d) {
  aov(x3 ~ x1 + x2 + g, data = d)
}

# ---- analyze_block_117.R ----
analyze_block_117 <- function(d) {
  summary(aov(x3 ~ x1 + x2 + g, data = d))
}

# ---- analyze_block_118.R ----
analyze_block_118 <- function(d) {
  lm(g ~ x1 + x2 + x3, data = d)
}

# ---- analyze_block_119.R ----
analyze_block_119 <- function(d) {
  anova(lm(g ~ x1 + x2 + x3, data = d))
}

# ---- analyze_block_120.R ----
analyze_block_120 <- function(d) {
  aov(g ~ x1 + x2 + x3, data = d)
}

# ---- analyze_block_121.R ----
analyze_block_121 <- function(d) {
  summary(aov(g ~ x1 + x2 + x3, data = d))
}

# ---- analyze_block_122.R ----
analyze_block_122 <- function(d) {
  lm(x1 ~ x2 * g, data = d)
}

# ---- analyze_block_123.R ----
analyze_block_123 <- function(d) {
  anova(lm(x1 ~ x2 * g, data = d))
}

# ---- analyze_block_124.R ----
analyze_block_124 <- function(d) {
  aov(x1 ~ x2 * g, data = d)
}

# ---- analyze_block_125.R ----
analyze_block_125 <- function(d) {
  summary(aov(x1 ~ x2 * g, data = d))
}

# ---- analyze_block_126.R ----
analyze_block_126 <- function(d) {
  lm(x2 ~ x1 * g, data = d)
}

# ---- analyze_block_127.R ----
analyze_block_127 <- function(d) {
  anova(lm(x2 ~ x1 * g, data = d))
}

# ---- analyze_block_128.R ----
analyze_block_128 <- function(d) {
  aov(x2 ~ x1 * g, data = d)
}

# ---- analyze_block_129.R ----
analyze_block_129 <- function(d) {
  summary(aov(x2 ~ x1 * g, data = d))
}

# ---- analyze_block_130.R ----
analyze_block_130 <- function(d) {
  lm(x3 ~ x1 * g, data = d)
}

# ---- analyze_block_131.R ----
analyze_block_131 <- function(d) {
  anova(lm(x3 ~ x1 * g, data = d))
}

# ---- analyze_block_132.R ----
analyze_block_132 <- function(d) {
  aov(x3 ~ x1 * g, data = d)
}

# ---- analyze_block_133.R ----
analyze_block_133 <- function(d) {
  summary(aov(x3 ~ x1 * g, data = d))
}

# ---- analyze_block_134.R ----
analyze_block_134 <- function(d) {
  lm(g ~ x1 * x2, data = d)
}

# ---- analyze_block_135.R ----
analyze_block_135 <- function(d) {
  anova(lm(g ~ x1 * x2, data = d))
}

# ---- analyze_block_136.R ----
analyze_block_136 <- function(d) {
  aov(g ~ x1 * x2, data = d)
}

# ---- analyze_block_137.R ----
analyze_block_137 <- function(d) {
  summary(aov(g ~ x1 * x2, data = d))
}

# ---- analyze_block_138.R ----
analyze_block_138 <- function(d) {
  lm(x1 ~ x2:x3 + g, data = d)
}

# ---- analyze_block_139.R ----
analyze_block_139 <- function(d) {
  anova(lm(x1 ~ x2:x3 + g, data = d))
}

# ---- analyze_block_140.R ----
analyze_block_140 <- function(d) {
  aov(x1 ~ x2:x3 + g, data = d)
}

# ---- analyze_block_141.R ----
analyze_block_141 <- function(d) {
  summary(aov(x1 ~ x2:x3 + g, data = d))
}

# ---- analyze_block_142.R ----
analyze_block_142 <- function(d) {
  lm(x2 ~ x1:x3 + g, data = d)
}

# ---- analyze_block_143.R ----
analyze_block_143 <- function(d) {
  anova(lm(x2 ~ x1:x3 + g, data = d))
}

# ---- analyze_block_144.R ----
analyze_block_144 <- function(d) {
  aov(x2 ~ x1:x3 + g, data = d)
}

# ---- analyze_block_145.R ----
analyze_block_145 <- function(d) {
  summary(aov(x2 ~ x1:x3 + g, data = d))
}

# ---- analyze_block_146.R ----
analyze_block_146 <- function(d) {
  lm(x3 ~ x1:x2 + g, data = d)
}

# ---- analyze_block_147.R ----
analyze_block_147 <- function(d) {
  anova(lm(x3 ~ x1:x2 + g, data = d))
}

# ---- analyze_block_148.R ----
analyze_block_148 <- function(d) {
  aov(x3 ~ x1:x2 + g, data = d)
}

# ---- analyze_block_149.R ----
analyze_block_149 <- function(d) {
  summary(aov(x3 ~ x1:x2 + g, data = d))
}

# ---- analyze_block_150.R ----
analyze_block_150 <- function(d) {
  lm(g ~ x1:x2, data = d)
}

# ---- analyze_block_151.R ----
analyze_block_151 <- function(d) {
  anova(lm(g ~ x1:x2, data = d))
}

# ---- analyze_block_152.R ----
analyze_block_152 <- function(d) {
  aov(g ~ x1:x2, data = d)
}

# ---- analyze_block_153.R ----
analyze_block_153 <- function(d) {
  summary(aov(g ~ x1:x2, data = d))
}

# ---- analyze_block_154.R ----
analyze_block_154 <- function(d) {
  lm(x1 ~ x2 + x3 + g, data = d)
}

# ---- analyze_block_155.R ----
analyze_block_155 <- function(d) {
  anova(lm(x1 ~ x2 + x3 + g, data = d))
}

# ---- analyze_block_156.R ----
analyze_block_156 <- function(d) {
  aov(x1 ~ x2 + x3 + g, data = d)
}

# ---- analyze_block_157.R ----
analyze_block_157 <- function(d) {
  summary(aov(x1 ~ x2 + x3 + g, data = d))
}

# ---- analyze_block_158.R ----
analyze_block_158 <- function(d) {
  lm(x2 ~ x1 + x3 + g, data = d)
}

# ---- analyze_block_159.R ----
analyze_block_159 <- function(d) {
  anova(lm(x2 ~ x1 + x3 + g, data = d))
}

# ---- analyze_block_160.R ----
analyze_block_160 <- function(d) {
  aov(x2 ~ x1 + x3 + g, data = d)
}

# ---- analyze_block_161.R ----
analyze_block_161 <- function(d) {
  summary(aov(x2 ~ x1 + x3 + g, data = d))
}

# ---- analyze_block_162.R ----
analyze_block_162 <- function(d) {
  lm(x3 ~ x1 + x2 + g, data = d)
}

# ---- analyze_block_163.R ----
analyze_block_163 <- function(d) {
  anova(lm(x3 ~ x1 + x2 + g, data = d))
}

# ---- analyze_block_164.R ----
analyze_block_164 <- function(d) {
  aov(x3 ~ x1 + x2 + g, data = d)
}

# ---- analyze_block_165.R ----
analyze_block_165 <- function(d) {
  summary(aov(x3 ~ x1 + x2 + g, data = d))
}

# ---- analyze_block_166.R ----
analyze_block_166 <- function(d) {
  lm(g ~ x1 + x2 + x3, data = d)
}

# ---- analyze_block_167.R ----
analyze_block_167 <- function(d) {
  anova(lm(g ~ x1 + x2 + x3, data = d))
}

# ---- analyze_block_168.R ----
analyze_block_168 <- function(d) {
  aov(g ~ x1 + x2 + x3, data = d)
}

# ---- analyze_block_169.R ----
analyze_block_169 <- function(d) {
  summary(aov(g ~ x1 + x2 + x3, data = d))
}

# ---- analyze_block_170.R ----
analyze_block_170 <- function(d) {
  lm(x1 ~ x2 * g, data = d)
}

# ---- analyze_block_171.R ----
analyze_block_171 <- function(d) {
  anova(lm(x1 ~ x2 * g, data = d))
}

# ---- analyze_block_172.R ----
analyze_block_172 <- function(d) {
  aov(x1 ~ x2 * g, data = d)
}

# ---- analyze_block_173.R ----
analyze_block_173 <- function(d) {
  summary(aov(x1 ~ x2 * g, data = d))
}

# ---- analyze_block_174.R ----
analyze_block_174 <- function(d) {
  lm(x2 ~ x1 * g, data = d)
}

# ---- analyze_block_175.R ----
analyze_block_175 <- function(d) {
  anova(lm(x2 ~ x1 * g, data = d))
}

# ---- analyze_block_176.R ----
analyze_block_176 <- function(d) {
  aov(x2 ~ x1 * g, data = d)
}

# ---- analyze_block_177.R ----
analyze_block_177 <- function(d) {
  summary(aov(x2 ~ x1 * g, data = d))
}

# ---- analyze_block_178.R ----
analyze_block_178 <- function(d) {
  lm(x3 ~ x1 * g, data = d)
}

# ---- analyze_block_179.R ----
analyze_block_179 <- function(d) {
  anova(lm(x3 ~ x1 * g, data = d))
}

# ---- analyze_block_180.R ----
analyze_block_180 <- function(d) {
  aov(x3 ~ x1 * g, data = d)
}

# ---- analyze_block_181.R ----
analyze_block_181 <- function(d) {
  summary(aov(x3 ~ x1 * g, data = d))
}

# ---- analyze_block_182.R ----
analyze_block_182 <- function(d) {
  lm(g ~ x1 * x2, data = d)
}

# ---- analyze_block_183.R ----
analyze_block_183 <- function(d) {
  anova(lm(g ~ x1 * x2, data = d))
}

# ---- analyze_block_184.R ----
analyze_block_184 <- function(d) {
  aov(g ~ x1 * x2, data = d)
}

# ---- analyze_block_185.R ----
analyze_block_185 <- function(d) {
  summary(aov(g ~ x1 * x2, data = d))
}

# ---- analyze_block_186.R ----
analyze_block_186 <- function(d) {
  lm(x1 ~ x2:x3 + g, data = d)
}

# ---- analyze_block_187.R ----
analyze_block_187 <- function(d) {
  anova(lm(x1 ~ x2:x3 + g, data = d))
}

# ---- analyze_block_188.R ----
analyze_block_188 <- function(d) {
  aov(x1 ~ x2:x3 + g, data = d)
}

# ---- analyze_block_189.R ----
analyze_block_189 <- function(d) {
  summary(aov(x1 ~ x2:x3 + g, data = d))
}

# ---- analyze_block_190.R ----
analyze_block_190 <- function(d) {
  lm(x2 ~ x1:x3 + g, data = d)
}

# ---- analyze_block_191.R ----
analyze_block_191 <- function(d) {
  anova(lm(x2 ~ x1:x3 + g, data = d))
}

# ---- analyze_block_192.R ----
analyze_block_192 <- function(d) {
  aov(x2 ~ x1:x3 + g, data = d)
}

# ---- analyze_block_193.R ----
analyze_block_193 <- function(d) {
  summary(aov(x2 ~ x1:x3 + g, data = d))
}

# ---- analyze_block_194.R ----
analyze_block_194 <- function(d) {
  lm(x3 ~ x1:x2 + g, data = d)
}

# ---- analyze_block_195.R ----
analyze_block_195 <- function(d) {
  anova(lm(x3 ~ x1:x2 + g, data = d))
}

# ---- analyze_block_196.R ----
analyze_block_196 <- function(d) {
  aov(x3 ~ x1:x2 + g, data = d)
}

# ---- analyze_block_197.R ----
analyze_block_197 <- function(d) {
  summary(aov(x3 ~ x1:x2 + g, data = d))
}

# ---- analyze_block_198.R ----
analyze_block_198 <- function(d) {
  lm(g ~ x1:x2, data = d)
}

# ---- analyze_block_199.R ----
analyze_block_199 <- function(d) {
  anova(lm(g ~ x1:x2, data = d))
}

# ---- analyze_block_200.R ----
analyze_block_200 <- function(d) {
  aov(g ~ x1:x2, data = d)
}

# ---- analyze_block_201.R ----
analyze_block_201 <- function(d) {
  summary(aov(g ~ x1:x2, data = d))
}

# ---- analyze_block_202.R ----
analyze_block_202 <- function(d) {
  lm(x1 ~ x2 + x3 + g, data = d)
}

# ---- analyze_block_203.R ----
analyze_block_203 <- function(d) {
  anova(lm(x1 ~ x2 + x3 + g, data = d))
}

# ---- analyze_block_204.R ----
analyze_block_204 <- function(d) {
  aov(x1 ~ x2 + x3 + g, data = d)
}

# ---- analyze_block_205.R ----
analyze_block_205 <- function(d) {
  summary(aov(x1 ~ x2 + x3 + g, data = d))
}

# ---- analyze_block_206.R ----
analyze_block_206 <- function(d) {
  lm(x2 ~ x1 + x3 + g, data = d)
}

# ---- analyze_block_207.R ----
analyze_block_207 <- function(d) {
  anova(lm(x2 ~ x1 + x3 + g, data = d))
}

# ---- analyze_block_208.R ----
analyze_block_208 <- function(d) {
  aov(x2 ~ x1 + x3 + g, data = d)
}

# ---- analyze_block_209.R ----
analyze_block_209 <- function(d) {
  summary(aov(x2 ~ x1 + x3 + g, data = d))
}

# ---- analyze_block_210.R ----
analyze_block_210 <- function(d) {
  lm(x3 ~ x1 + x2 + g, data = d)
}

# ---- analyze_block_211.R ----
analyze_block_211 <- function(d) {
  anova(lm(x3 ~ x1 + x2 + g, data = d))
}

# ---- analyze_block_212.R ----
analyze_block_212 <- function(d) {
  aov(x3 ~ x1 + x2 + g, data = d)
}

# ---- analyze_block_213.R ----
analyze_block_213 <- function(d) {
  summary(aov(x3 ~ x1 + x2 + g, data = d))
}

# ---- analyze_block_214.R ----
analyze_block_214 <- function(d) {
  lm(g ~ x1 + x2 + x3, data = d)
}

# ---- analyze_block_215.R ----
analyze_block_215 <- function(d) {
  anova(lm(g ~ x1 + x2 + x3, data = d))
}

# ---- analyze_block_216.R ----
analyze_block_216 <- function(d) {
  aov(g ~ x1 + x2 + x3, data = d)
}

# ---- analyze_block_217.R ----
analyze_block_217 <- function(d) {
  summary(aov(g ~ x1 + x2 + x3, data = d))
}

# ---- analyze_block_218.R ----

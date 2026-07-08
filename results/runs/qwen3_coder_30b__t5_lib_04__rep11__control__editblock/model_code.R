I'll make the requested changes to the script. Here are the modifications:

1. For standardizing x1, I'll divide by sd(x1) so that sdz == 1
2. For the linear model, I'll include x2 in the formula
3. For counting, I'll change the condition from x1 > 0 to x1 > 1
4. For the linear model, I'll include x2 in the formula

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_5 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_6 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_7 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_8 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_9 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_12 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_13 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_14 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_17 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_20 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_21 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_41 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_42 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_47 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_51 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_52 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_53 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_54 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_56 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_58 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_61 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_62 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_63 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_66 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_67 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_68 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_69 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_70 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_71 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_72 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_73 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_74 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_75 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_76 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_77 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_78 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_79 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_80 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_81 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_82 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_83 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_84 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_85 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_86 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_87 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_88 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_89 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_90 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_91 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_92 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_93 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_94 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_95 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_96 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_97 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_98 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_99 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}
analyze_block_100 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

# ---- model functions ----
analyze_block_101 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_102 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_103 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_104 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_105 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_106 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_107 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_108 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_109 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_110 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_111 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_112 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_113 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_114 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_115 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_116 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_117 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_118 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_119 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_120 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_121 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_122 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_123 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_124 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_125 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_126 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_127 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_128 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_129 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_130 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_131 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_132 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_133 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_134 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_135 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_136 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_137 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_138 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_139 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_140 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_141 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_142 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_143 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_144 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_145 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_146 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_147 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_148 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_149 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_150 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_151 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_152 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_153 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_154 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_155 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_156 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_157 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_158 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_159 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_160 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_161 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_162 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_163 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_164 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_165 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_166 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_167 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_168 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_169 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_170 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_171 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_172 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_173 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_174 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_175 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_176 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_177 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_178 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_179 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_180 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_181 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_182 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_183 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_184 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_185 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_186 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_187 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_188 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_189 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_190 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_191 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_192 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_193 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_194 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_195 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_196 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_197 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2, data = d)
  list(r2 = summary(model)$r.squared)
}
analyze_block_198 <- function(d) {
  model <- lm(d$y ~ d$x1 + d

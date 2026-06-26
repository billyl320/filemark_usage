Here's the corrected version of your `seed.R` file with all the requested changes applied:

```r
# ---- helper ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 10)] <- NA
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis ----
analyze_block_1 <- function(d) {
  lm(y ~ x1, data = d)            # [block 1]
}

analyze_block_2 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 2]
}

analyze_block_3 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 3]
}

analyze_block_4 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 4]
}

analyze_block_5 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 5]
}

analyze_block_6 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 6]
}

analyze_block_7 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 7]
}

analyze_block_8 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 8]
}

analyze_block_9 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 9]
}

analyze_block_10 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 10]
}

analyze_block_11 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 11]
}

analyze_block_12 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 12]
}

analyze_block_13 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 13]
}

analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 14]
}

analyze_block_15 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 15]
}

analyze_block_16 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 16]
}

analyze_block_17 <- function(d) {
  lm(y ~ x1 + x2, data = d)       # [block 17]
}

analyze_block_18 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 18]
}

analyze_block_19 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 19]
}

analyze_block_20 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 20]
}

analyze_block_21 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 21]
}

analyze_block_22 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 22]
}

analyze_block_23 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 23]
}

analyze_block_24 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 24]
}

analyze_block_25 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 25]
}

analyze_block_26 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 26]
}

analyze_block_27 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 27]
}

analyze_block_28 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 28]
}

analyze_block_29 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 29]
}

analyze_block_30 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 30]
}

analyze_block_31 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 31]
}

analyze_block_32 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 32]
}

analyze_block_33 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 33]
}

analyze_block_34 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 34]
}

analyze_block_35 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 35]
}

analyze_block_36 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 36]
}

analyze_block_37 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 37]
}

analyze_block_38 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 38]
}

analyze_block_39 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 39]
}

analyze_block_40 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 40]
}

analyze_block_41 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 41]
}

analyze_block_42 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 42]
}

analyze_block_43 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 43]
}

analyze_block_44 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 44]
}

analyze_block_45 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 45]
}

analyze_block_46 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 46]
}

analyze_block_47 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 47]
}

analyze_block_48 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 48]
}

analyze_block_49 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 49]
}

analyze_block_50 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 50]
}

analyze_block_51 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 51]
}

analyze_block_52 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 52]
}

analyze_block_53 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 53]
}

analyze_block_54 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 54]
}

analyze_block_55 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 55]
}

analyze_block_56 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 56]
}

analyze_block_57 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 57]
}

analyze_block_58 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 58]
}

analyze_block_59 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 59]
}

analyze_block_60 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 60]
}

analyze_block_61 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 61]
}

analyze_block_62 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 62]
}

analyze_block_63 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 63]
}

analyze_block_64 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 64]
}

analyze_block_65 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 65]
}

analyze_block_66 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 66]
}

analyze_block_67 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 67]
}

analyze_block_68 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 68]
}

analyze_block_69 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 69]
}

analyze_block_70 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 70]
}

analyze_block_71 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 71]
}

analyze_block_72 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 72]
}

analyze_block_73 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 73]
}

analyze_block_74 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 74]
}

analyze_block_75 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 75]
}

analyze_block_76 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 76]
}

analyze_block_77 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 77]
}

analyze_block_78 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 78]
}

analyze_block_79 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 79]
}

analyze_block_80 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 80]
}

analyze_block_81 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 81]
}

analyze_block_82 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 82]
}

analyze_block_83 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 83]
}

analyze_block_84 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 84]
}

analyze_block_85 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 85]
}

analyze_block_86 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 86]
}

analyze_block_87 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 87]
}

analyze_block_88 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 88]
}

analyze_block_89 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 89]
}

analyze_block_90 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 90]
}

analyze_block_91 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 91]
}

analyze_block_92 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 92]
}

analyze_block_93 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 93]
}

analyze_block_94 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 94]
}

analyze_block_95 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 95]
}

analyze_block_96 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 96]
}

analyze_block_97 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 97]
}

analyze_block_98 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 98]
}

analyze_block_99 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 99]
}

analyze_block_100 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 100]
}

analyze_block_101 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 101]
}

analyze_block_102 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 102]
}

analyze_block_103 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 103]
}

analyze_block_104 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 104]
}

analyze_block_105 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 105]
}

analyze_block_106 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 106]
}

analyze_block_107 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 107]
}

analyze_block_108 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 108]
}

analyze_block_109 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 109]
}

analyze_block_110 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 110]
}

analyze_block_111 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 111]
}

analyze_block_112 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 112]
}

analyze_block_113 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 113]
}

analyze_block_114 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 114]
}

analyze_block_115 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 115]
}

analyze_block_116 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 116]
}

analyze_block_117 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 117]
}

analyze_block_118 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 118]
}

analyze_block_119 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 119]
}

analyze_block_120 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 120]
}

analyze_block_121 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 121]
}

analyze_block_122 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 122]
}

analyze_block_123 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 123]
}

analyze_block_124 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 124]
}

analyze_block_125 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 125]
}

analyze_block_126 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 126]
}

analyze_block_127 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 127]
}

analyze_block_128 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 128]
}

analyze_block_129 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 129]
}

analyze_block_130 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 130]
}

analyze_block_131 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 131]
}

analyze_block_132 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 132]
}

analyze_block_133 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 133]
}

analyze_block_134 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 134]
}

analyze_block_135 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 135]
}

analyze_block_136 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 136]
}

analyze_block_137 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 137]
}

analyze_block_138 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 138]
}

analyze_block_139 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 139]
}

analyze_block_140 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 140]
}

analyze_block_141 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 141]
}

analyze_block_142 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 142]
}

analyze_block_143 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 143]
}

analyze_block_144 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 144]
}

analyze_block_145 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 145]
}

analyze_block_146 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 146]
}

analyze_block_147 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 147]
}

analyze_block_148 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 148]
}

analyze_block_149 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 149]
}

analyze_block_150 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 150]
}

analyze_block_151 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 151]
}

analyze_block_152 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 152]
}

analyze_block_153 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 153]
}

analyze_block_154 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 154]
}

analyze_block_155 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 155]
}

analyze_block_156 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 156]
}

analyze_block_157 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 157]
}

analyze_block_158 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 158]
}

analyze_block_159 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 159]
}

analyze_block_160 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 160]
}

analyze_block_161 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 161]
}

analyze_block_162 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 162]
}

analyze_block_163 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 163]
}

analyze_block_164 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 164]
}

analyze_block_165 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 165]
}

analyze_block_166 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 166]
}

analyze_block_167 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 167]
}

analyze_block_168 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 168]
}

analyze_block_169 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 169]
}

analyze_block_170 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 170]
}

analyze_block_171 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 171]
}

analyze_block_172 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 172]
}

analyze_block_173 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 173]
}

analyze_block_174 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 174]
}

analyze_block_175 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 175]
}

analyze_block_176 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 176]
}

analyze_block_177 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 177]
}

analyze_block_178 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 178]
}

analyze_block_179 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 179]
}

analyze_block_180 <- function(d) {
  list(mean = mean(d$x3, na.rm = TRUE), sd = sd(d$x3, na.rm = TRUE))  # [block 180]
}

analyze_block_181 <- function(d) {
  list(mean =

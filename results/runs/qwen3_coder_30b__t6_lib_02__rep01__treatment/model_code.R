Here's the corrected version of your code with all the requested changes applied:

```r
# ---- helper ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 100)] <- NA
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 4]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 5]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 8]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 11]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 19]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 22]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 24]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 25]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 27]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
  list(count = cnt)
}
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 32]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 34]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 37]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 39]
  list(count = cnt)
}
analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 42]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 47]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 51]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 52]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 53]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 54]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 55]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 56]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 57]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 58]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 59]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 60]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 61]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 62]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_63 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 63]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 64]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 65]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 66]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 67]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_68 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 68]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_69 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 69]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 70]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 71]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 72]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 73]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 74]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 75]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 76]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 77]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 78]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 79]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 80]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 81]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_82 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 82]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_83 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 83]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 84]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_85 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 85]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_86 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 86]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 87]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_88 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 88]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 89]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 90]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 91]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 92]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_93 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 93]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 94]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 95]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 96]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 97]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_98 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 98]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 99]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_100 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 100]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_101 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 101]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_102 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 102]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_103 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 103]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_104 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 104]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_105 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 105]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_106 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 106]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_107 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 107]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_108 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 108]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_109 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 109]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_110 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 110]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_111 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 111]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_112 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 112]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_113 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 113]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_114 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 114]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_115 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 115]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_116 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 116]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_117 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 117]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_118 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 118]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_119 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 119]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_120 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 120]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_121 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 121]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_122 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 122]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_123 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 123]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_124 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 124]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_125 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 125]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_126 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 126]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_127 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 127]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_128 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 128]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_129 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 129]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_130 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 130]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_131 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 131]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_132 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 132]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_133 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 133]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_134 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 134]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_135 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 135]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_136 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 136]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_137 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 137]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_138 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 138]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_139 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 139]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_140 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 140]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_141 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 141]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_142 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 142]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_143 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 143]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_144 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 144]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_145 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 145]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_146 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 146]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_147 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 147]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_148 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 148]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_149 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 149]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_150 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 150]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_151 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 151]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_152 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 152]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_153 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 153]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_154 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 154]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_155 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 155]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_156 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 156]
  list(coef = coef(m), rse = summary(m)$sigma)
}
analyze_block_157 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block

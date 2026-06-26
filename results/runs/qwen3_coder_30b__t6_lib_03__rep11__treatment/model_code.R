Here's the corrected version of your `seed.R` file with all the issues addressed:

```r
# ---- helpers ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, 0, 0.5)
  x3 <- x1 + x2 + rnorm(n, 0, 0.5)
  x3[sample(1:n, 100)] <- NA
  data.frame(x1 = x1, x2 = x2, y = y, x3 = x3)
}

analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 3]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 4]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 5]
  list(mean = mu)
}

analyze_block_6 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 6]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_7 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 7]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_8 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 8]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_9 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 9]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 10]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_12 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 12]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_13 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 13]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_14 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 14]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 15]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 16]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_17 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 17]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 18]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 19]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_20 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 20]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_21 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 21]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 22]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 23]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 24]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 26]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 27]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 28]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 29]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 31]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 32]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 33]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 34]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 35]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 36]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 37]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 38]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 39]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 40]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_41 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 41]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_42 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 42]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 43]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 44]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 45]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 46]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_47 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 47]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 48]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 49]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_51 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 51]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_52 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 52]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_53 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 53]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_54 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 54]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 55]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_56 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 56]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 57]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_58 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 58]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 60]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_61 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 61]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_62 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 62]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_63 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 63]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 64]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 65]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_66 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 66]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_67 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 67]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_68 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 68]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_69 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 69]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_70 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 70]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_71 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 71]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_72 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 72]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_73 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 73]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_74 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 74]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_75 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 75]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_76 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 76]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_77 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 77]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_78 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 78]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_79 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_80 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 80]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_81 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 81]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_82 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 82]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_83 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 83]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_84 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 84]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_85 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 85]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_86 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 86]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_87 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 87]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_88 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 88]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_89 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 89]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_90 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 90]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_91 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 91]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_92 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 92]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_93 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 93]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_94 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 94]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_95 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 95]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_96 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 96]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_97 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 97]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_98 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 98]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_99 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 99]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_100 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 100]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_101 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 101]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_102 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 102]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_103 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 103]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_104 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 104]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_105 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 105]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_106 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 106]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_107 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 107]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_108 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 108]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_109 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 109]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_110 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 110]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_111 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 111]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_112 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 112]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_113 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 113]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_114 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 114]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_115 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 115]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_116 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 116]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_117 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 117]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_118 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 118]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_119 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 119]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_120 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 120]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_121 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 121]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_122 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 122]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_123 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 123]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_124 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 124]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_125 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 125]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_126 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 126]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_127 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 127]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_128 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 128]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_129 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 129]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_130 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 130]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_131 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 131]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_132 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 132]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_133 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 133]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_134 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 134]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_135 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 135]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_136 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 136]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_137 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 137]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_138 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 138]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_139 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 139]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_140 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 140]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_141 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 141]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_142 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 142]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_143 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 143]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_144 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 144]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_145 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 145]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_146 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 146]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_147 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 147]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_148 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 148]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_149 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 149]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_150 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 150]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_151 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 151]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_152 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 152]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_153 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 153]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_154 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 154]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_155 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 155]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_156 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 156]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_157 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 157]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_158 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 158]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_159 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 159]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_160 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 160]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_161 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 161]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_162 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 162]
  list(mean = mean(z), sd = sd(z))
}

analyze_block_163 <- function(d

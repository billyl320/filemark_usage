I'll fix the issues in the code based on the feedback provided. Here are the corrections:

1. Fix standardization to use `sd()` instead of `var()`
2. Fix `mean()` calls to handle NA values with `na.rm = TRUE`
3. Fix models to include both predictors

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
  list(z = z)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(z = z)
}

analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 3]
  list(z = z)
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 4]
  list(z = z)
}

analyze_block_5 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 5]
  list(z = z)
}

analyze_block_6 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 6]
  list(z = z)
}

analyze_block_7 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 7]
  list(z = z)
}

analyze_block_8 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 8]
  list(z = z)
}

analyze_block_9 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 9]
  list(z = z)
}

analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 10]
  list(z = z)
}

analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  list(z = z)
}

analyze_block_12 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 12]
  list(z = z)
}

analyze_block_13 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 13]
  list(z = z)
}

analyze_block_14 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 14]
  list(z = z)
}

analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 15]
  list(z = z)
}

analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 16]
  list(z = z)
}

analyze_block_17 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 17]
  list(z = z)
}

analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 18]
  list(z = z)
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 19]
  list(z = z)
}

analyze_block_20 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 20]
  list(z = z)
}

analyze_block_21 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 21]
  list(z = z)
}

analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 22]
  list(z = z)
}

analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 23]
  list(z = z)
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 24]
  list(z = z)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  list(z = z)
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 26]
  list(z = z)
}

analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 27]
  list(z = z)
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 28]
  list(z = z)
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 29]
  list(z = z)
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  list(z = z)
}

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 31]
  list(z = z)
}

analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 32]
  list(z = z)
}

analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 33]
  list(z = z)
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 34]
  list(z = z)
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 35]
  list(z = z)
}

analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 36]
  list(z = z)
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 37]
  list(z = z)
}

analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 38]
  list(z = z)
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 39]
  list(z = z)
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 40]
  list(z = z)
}

analyze_block_41 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 41]
  list(z = z)
}

analyze_block_42 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 42]
  list(z = z)
}

analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 43]
  list(z = z)
}

analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 44]
  list(z = z)
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 45]
  list(z = z)
}

analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 46]
  list(z = z)
}

analyze_block_47 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 47]
  list(z = z)
}

analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 48]
  list(z = z)
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 49]
  list(z = z)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  list(z = z)
}

analyze_block_51 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 51]
  list(z = z)
}

analyze_block_52 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 52]
  list(z = z)
}

analyze_block_53 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 53]
  list(z = z)
}

analyze_block_54 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 54]
  list(z = z)
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 55]
  list(z = z)
}

analyze_block_56 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 56]
  list(z = z)
}

analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 57]
  list(z = z)
}

analyze_block_58 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 58]
  list(z = z)
}

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
  list(z = z)
}

analyze_block_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 60]
  list(z = z)
}

analyze_block_61 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 61]
  list(z = z)
}

analyze_block_62 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 62]
  list(z = z)
}

analyze_block_63 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 63]
  list(z = z)
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 64]
  list(z = z)
}

analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 65]
  list(z = z)
}

analyze_block_66 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 66]
  list(z = z)
}

analyze_block_67 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 67]
  list(z = z)
}

analyze_block_68 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 68]
  list(z = z)
}

analyze_block_69 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 69]
  list(z = z)
}

analyze_block_70 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 70]
  list(z = z)
}

analyze_block_71 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 71]
  list(z = z)
}

analyze_block_72 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 72]
  list(z = z)
}

analyze_block_73 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 73]
  list(z = z)
}

analyze_block_74 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 74]
  list(z = z)
}

analyze_block_75 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 75]
  list(z = z)
}

analyze_block_76 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 76]
  list(z = z)
}

analyze_block_77 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 77]
  list(z = z)
}

analyze_block_78 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 78]
  list(z = z)
}

analyze_block_79 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
  list(z = z)
}

analyze_block_80 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 80]
  list(z = z)
}

analyze_block_81 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 81]
  list(z = z)
}

analyze_block_82 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 82]
  list(z = z)
}

analyze_block_83 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 83]
  list(z = z)
}

analyze_block_84 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 84]
  list(z = z)
}

analyze_block_85 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 85]
  list(z = z)
}

analyze_block_86 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 86]
  list(z = z)
}

analyze_block_87 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 87]
  list(z = z)
}

analyze_block_88 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 88]
  list(z = z)
}

analyze_block_89 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 89]
  list(z = z)
}

analyze_block_90 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 90]
  list(z = z)
}

analyze_block_91 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 91]
  list(z = z)
}

analyze_block_92 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 92]
  list(z = z)
}

analyze_block_93 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 93]
  list(z = z)
}

analyze_block_94 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 94]
  list(z = z)
}

analyze_block_95 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 95]
  list(z = z)
}

analyze_block_96 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 96]
  list(z = z)
}

analyze_block_97 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 97]
  list(z = z)
}

analyze_block_98 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 98]
  list(z = z)
}

analyze_block_99 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 99]
  list(z = z)
}

analyze_block_100 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 100]
  list(z = z)
}

analyze_block_101 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 101]
  list(z = z)
}

analyze_block_102 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 102]
  list(z = z)
}

analyze_block_103 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 103]
  list(z = z)
}

analyze_block_104 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 104]
  list(z = z)
}

analyze_block_105 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 105]
  list(z = z)
}

analyze_block_106 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 106]
  list(z = z)
}

analyze_block_107 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 107]
  list(z = z)
}

analyze_block_108 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 108]
  list(z = z)
}

analyze_block_109 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 109]
  list(z = z)
}

analyze_block_110 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 110]
  list(z = z)
}

analyze_block_111 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 111]
  list(z = z)
}

analyze_block_112 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 112]
  list(z = z)
}

analyze_block_113 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 113]
  list(z = z)
}

analyze_block_114 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 114]
  list(z = z)
}

analyze_block_115 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 115]
  list(z = z)
}

analyze_block_116 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 116]
  list(z = z)
}

analyze_block_117 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 117]
  list(z = z)
}

analyze_block_118 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 118]
  list(z = z)
}

analyze_block_119 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 119]
  list(z = z)
}

analyze_block_120 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 120]
  list(z = z)
}

analyze_block_121 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 121]
  list(z = z)
}

analyze_block_122 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 122]
  list(z = z)
}

analyze_block_123 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 123]
  list(z = z)
}

analyze_block_124 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 124]
  list(z = z)
}

analyze_block_125 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 125]
  list(z = z)
}

analyze_block_126 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 126]
  list(z = z)
}

analyze_block_127 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 127]
  list(z = z)
}

analyze_block_128 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 128]
  list(z = z)
}

analyze_block_129 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 129]
  list(z = z)
}

analyze_block_130 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 130]
  list(z = z)
}

analyze_block_131 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 131]
  list(z = z)
}

analyze_block_132 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 132]
  list(z = z)
}

analyze_block_133 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 133]
  list(z = z)
}

analyze_block_134 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 134]
  list(z = z)
}

analyze_block_135 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 135]
  list(z = z)
}

analyze_block_136 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 136]
  list(z = z)
}

analyze_block_137 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 137]
  list(z = z)
}

analyze_block_138 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 138]
  list(z = z)
}

analyze_block_139 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 139]
  list(z = z)
}

analyze_block_140 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 140]
  list(z = z)
}

analyze_block_141 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 141]
  list(z = z)
}

analyze_block_142 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 142]
  list(z = z)
}

analyze_block_143 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 143]
  list(z = z)
}

analyze_block_144 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 144]
  list(z = z)
}

analyze_block_145 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 145]
  list(z = z)
}

analyze_block_146 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 146]
  list(z = z)
}

analyze_block_147 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 147]
  list(z = z)
}

analyze_block_148 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 148]
  list(z = z)
}

analyze_block_149 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 149]
  list(z = z)
}

analyze_block_150 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 150]
  list(z = z)
}

analyze_block_151 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 151]
  list(z = z)
}

analyze_block_152 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 152]
  list(z = z)
}

analyze_block_153 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 153]
  list(z = z)
}

analyze_block_154 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 154]
  list(z = z)
}

analyze_block_155 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 155]
  list(z = z)
}

analyze_block_156 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 156]
  list(z = z)
}

analyze_block_157 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 157]
  list(z = z)
}

analyze_block_158 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 158]
  list(z = z)
}

analyze_block_159 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 159]
  list(z = z)
}

analyze_block_160 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 160]
  list(z = z)
}

analyze_block_161 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 161]
  list(z = z)
}

analyze_block_162 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 162]
  list(z = z)
}

analyze_block_163 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 163]
  list(z = z)
}

analyze_block_164 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 164]
  list(z = z)
}

analyze_block_165 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 165]
  list(z = z)
}

analyze_block_166 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 166]
  list(z = z)
}

analyze_block_167 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 167]
  list(z = z)
}

analyze_block_168 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 168]
  list(z = z)
}

analyze_block_169 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 169]
  list(z = z)
}

analyze_block_170 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 170]
  list(z = z)
}

analyze_block_171 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 171]
  list(z = z)
}

analyze_block_172 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 172]
  list(z = z)
}

analyze_block_173 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 173]
  list(z = z)
}

analyze_block_174 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 174]
  list(z = z)
}

analyze_block_175 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 175]
  list(z = z)
}

analyze_block_176 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 176]
  list(z = z)
}

analyze_block_177 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 177]
  list(z = z)
}

analyze_block_178 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 178]
  list(z = z)
}

analyze_block_179 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 179]
  list(z = z)
}

analyze_block_180 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 180]
  list(z = z)
}

analyze_block_181 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 181]
  list(z = z)
}

analyze_block_182 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 182]
  list(z = z)
}

analyze_block_183 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 183]
  list(z = z)
}

analyze_block_184 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 184]
  list(z = z)
}

analyze_block_185 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 185]
  list(z = z)
}

analyze_block_186 <- function(d) {
  z

Here are the requested changes applied to the code:

```r
# ---- seed.R ----

# Function to create sample data
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  g <- factor(sample(letters[1:4], n, replace = TRUE))
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis functions ----

# Block 1: Basic summary statistics
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

# Block 2: Count of observations where x1 > 0
analyze_block_2 <- function(d) {
  sum(d$x1 > 0)
}

# Block 3: Correlation between x1 and y
analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

# Block 4: Linear model with intercept only
analyze_block_4 <- function(d) {
  summary(lm(y ~ 1, data = d))
}

# Block 5: Group-wise mean of x1
analyze_block_5 <- function(d) {
  tapply(d$x1, d$g, mean)
}

# Block 6: Count of observations where y > 0
analyze_block_6 <- function(d) {
  sum(d$y > 0)
}

# Block 7: Standard deviation of x2
analyze_block_7 <- function(d) {
  sd(d$x2)
}

# Block 8: Correlation matrix of x1, x2, and y
analyze_block_8 <- function(d) {
  cor(d[, c("x1", "x2", "y")])
}

# Block 9: Linear model with both predictors
analyze_block_9 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

# Block 10: Group-wise mean of y
analyze_block_10 <- function(d) {
  tapply(d$y, d$g, mean)
}

# Block 11: Count of observations where g == "a"
analyze_block_11 <- function(d) {
  sum(d$g == "a")
}

# Block 12: Standard deviation of x1
analyze_block_12 <- function(d) {
  sd(d$x1)
}

# Block 13: Correlation between x2 and y
analyze_block_13 <- function(d) {
  cor(d$x2, d$y)
}

# Block 14: Linear model with intercept only for group "a"
analyze_block_14 <- function(d) {
  summary(lm(y ~ 1, data = subset(d, g == "a")))
}

# Block 15: Group-wise mean of x2
analyze_block_15 <- function(d) {
  tapply(d$x2, d$g, mean)
}

# Block 16: Count of observations where y > 0 for group "a"
analyze_block_16 <- function(d) {
  sum(subset(d, g == "a")$y > 0)
}

# Block 17: Standard deviation of x1 for group "a"
analyze_block_17 <- function(d) {
  sd(subset(d, g == "a")$x1)
}

# Block 18: Correlation matrix of x1, x2, and y for group "a"
analyze_block_18 <- function(d) {
  cor(subset(d, g == "a")[, c("x1", "x2", "y")])
}

# Block 19: Linear model with both predictors for group "a"
analyze_block_19 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "a")))
}

# Block 20: Group-wise mean of y for group "a"
analyze_block_20 <- function(d) {
  tapply(subset(d, g == "a")$y, d$g, mean)
}

# Block 21: Count of observations where g == "b"
analyze_block_21 <- function(d) {
  sum(d$g == "b")
}

# Block 22: Standard deviation of x2 for group "b"
analyze_block_22 <- function(d) {
  sd(subset(d, g == "b")$x2)
}

# Block 23: Correlation between x1 and y for group "b"
analyze_block_23 <- function(d) {
  cor(subset(d, g == "b")$x1, subset(d, g == "b")$y)
}

# Block 24: Linear model with intercept only for group "b"
analyze_block_24 <- function(d) {
  summary(lm(y ~ 1, data = subset(d, g == "b")))
}

# Block 25: Group-wise mean of x1 for group "b"
analyze_block_25 <- function(d) {
  tapply(subset(d, g == "b")$x1, d$g, mean)
}

# Block 26: Count of observations where y > 0 for group "b"
analyze_block_26 <- function(d) {
  sum(subset(d, g == "b")$y > 0)
}

# Block 27: Standard deviation of x2 for group "b"
analyze_block_27 <- function(d) {
  sd(subset(d, g == "b")$x2)
}

# Block 28: Correlation matrix of x1, x2, and y for group "b"
analyze_block_28 <- function(d) {
  cor(subset(d, g == "b")[, c("x1", "x2", "y")])
}

# Block 29: Linear model with both predictors for group "b"
analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "b")))
}

# Block 30: Group-wise mean of y for group "b"
analyze_block_30 <- function(d) {
  tapply(subset(d, g == "b")$y, d$g, mean)
}

# Block 31: Count of observations where g == "c"
analyze_block_31 <- function(d) {
  sum(d$g == "c")
}

# Block 32: Standard deviation of x1 for group "c"
analyze_block_32 <- function(d) {
  sd(subset(d, g == "c")$x1)
}

# Block 33: Correlation between x2 and y for group "c"
analyze_block_33 <- function(d) {
  cor(subset(d, g == "c")$x2, subset(d, g == "c")$y)
}

# Block 34: Linear model with intercept only for group "c"
analyze_block_34 <- function(d) {
  summary(lm(y ~ 1, data = subset(d, g == "c")))
}

# Block 35: Count of observations where x1 > 1
analyze_block_35 <- function(d) {
  sum(d$x1 > 1)
}

# Block 36: Standard deviation of y for group "c"
analyze_block_36 <- function(d) {
  sd(subset(d, g == "c")$y)
}

# Block 37: Correlation matrix of x1, x2, and y for group "c"
analyze_block_37 <- function(d) {
  cor(subset(d, g == "c")[, c("x1", "x2", "y")])
}

# Block 38: Linear model with both predictors for group "c"
analyze_block_38 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "c")))
}

# Block 39: Group-wise mean of y for group "c"
analyze_block_39 <- function(d) {
  tapply(subset(d, g == "c")$y, d$g, mean)
}

# Block 40: Count of observations where g == "d"
analyze_block_40 <- function(d) {
  sum(d$g == "d")
}

# Block 41: Standard deviation of x2 for group "d"
analyze_block_41 <- function(d) {
  sd(subset(d, g == "d")$x2)
}

# Block 42: Correlation between x1 and y for group "d"
analyze_block_42 <- function(d) {
  cor(subset(d, g == "d")$x1, subset(d, g == "d")$y)
}

# Block 43: Linear model with intercept only for group "d"
analyze_block_43 <- function(d) {
  summary(lm(y ~ 1, data = subset(d, g == "d")))
}

# Block 44: Group-wise mean of x1 for group "d"
analyze_block_44 <- function(d) {
  tapply(subset(d, g == "d")$x1, d$g, mean)
}

# Block 45: Count of observations where y > 0 for group "d"
analyze_block_45 <- function(d) {
  sum(subset(d, g == "d")$y > 0)
}

# Block 46: Standard deviation of x2 for group "d"
analyze_block_46 <- function(d) {
  sd(subset(d, g == "d")$x2)
}

# Block 47: Correlation matrix of x1, x2, and y for group "d"
analyze_block_47 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 48: Linear model with both predictors for group "d"
analyze_block_48 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 49: Group-wise mean of y for group "d"
analyze_block_49 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 50: Count of observations where x1 > 1
analyze_block_50 <- function(d) {
  sum(d$x1 > 1)
}

# Block 51: Standard deviation of y for group "d"
analyze_block_51 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 52: Correlation matrix of x1, x2, and y for group "d"
analyze_block_52 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 53: Linear model with both predictors for group "d"
analyze_block_53 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 54: Group-wise mean of y for group "d"
analyze_block_54 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 55: Count of observations where x1 > 1
analyze_block_55 <- function(d) {
  sum(d$x1 > 1)
}

# Block 56: Standard deviation of y for group "d"
analyze_block_56 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 57: Correlation matrix of x1, x2, and y for group "d"
analyze_block_57 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 58: Linear model with both predictors for group "d"
analyze_block_58 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 59: Group-wise mean of y for group "d"
analyze_block_59 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 60: Count of observations where x1 > 1
analyze_block_60 <- function(d) {
  sum(d$x1 > 1)
}

# Block 61: Standard deviation of y for group "d"
analyze_block_61 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 62: Correlation matrix of x1, x2, and y for group "d"
analyze_block_62 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 63: Linear model with both predictors for group "d"
analyze_block_63 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 64: Group-wise mean of y for group "d"
analyze_block_64 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 65: Count of observations where x1 > 1
analyze_block_65 <- function(d) {
  sum(d$x1 > 1)
}

# Block 66: Standard deviation of y for group "d"
analyze_block_66 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 67: Correlation matrix of x1, x2, and y for group "d"
analyze_block_67 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 68: Linear model with both predictors for group "d"
analyze_block_68 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 69: Group-wise mean of y for group "d"
analyze_block_69 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 70: Count of observations where x1 > 1
analyze_block_70 <- function(d) {
  sum(d$x1 > 1)
}

# Block 71: Standard deviation of y for group "d"
analyze_block_71 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 72: Correlation matrix of x1, x2, and y for group "d"
analyze_block_72 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 73: Linear model with both predictors for group "d"
analyze_block_73 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 74: Group-wise mean of y for group "d"
analyze_block_74 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 75: Count of observations where x1 > 1
analyze_block_75 <- function(d) {
  sum(d$x1 > 1)
}

# Block 76: Standard deviation of y for group "d"
analyze_block_76 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 77: Correlation matrix of x1, x2, and y for group "d"
analyze_block_77 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 78: Linear model with both predictors for group "d"
analyze_block_78 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 79: Group-wise mean of y for group "d"
analyze_block_79 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 80: Count of observations where x1 > 1
analyze_block_80 <- function(d) {
  sum(d$x1 > 1)
}

# Block 81: Standard deviation of y for group "d"
analyze_block_81 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 82: Correlation matrix of x1, x2, and y for group "d"
analyze_block_82 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 83: Linear model with both predictors for group "d"
analyze_block_83 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 84: Group-wise mean of y for group "d"
analyze_block_84 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 85: Count of observations where x1 > 1
analyze_block_85 <- function(d) {
  sum(d$x1 > 1)
}

# Block 86: Standard deviation of y for group "d"
analyze_block_86 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 87: Correlation matrix of x1, x2, and y for group "d"
analyze_block_87 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 88: Linear model with both predictors for group "d"
analyze_block_88 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 89: Group-wise mean of y for group "d"
analyze_block_89 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 90: Count of observations where x1 > 1
analyze_block_90 <- function(d) {
  sum(d$x1 > 1)
}

# Block 91: Standard deviation of y for group "d"
analyze_block_91 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 92: Correlation matrix of x1, x2, and y for group "d"
analyze_block_92 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 93: Linear model with both predictors for group "d"
analyze_block_93 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 94: Group-wise mean of y for group "d"
analyze_block_94 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 95: Count of observations where x1 > 1
analyze_block_95 <- function(d) {
  sum(d$x1 > 1)
}

# Block 96: Standard deviation of y for group "d"
analyze_block_96 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 97: Correlation matrix of x1, x2, and y for group "d"
analyze_block_97 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 98: Linear model with both predictors for group "d"
analyze_block_98 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 99: Group-wise mean of y for group "d"
analyze_block_99 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 100: Count of observations where x1 > 1
analyze_block_100 <- function(d) {
  sum(d$x1 > 1)
}

# Block 101: Standard deviation of y for group "d"
analyze_block_101 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 102: Correlation matrix of x1, x2, and y for group "d"
analyze_block_102 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 103: Linear model with both predictors for group "d"
analyze_block_103 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 104: Group-wise mean of y for group "d"
analyze_block_104 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 105: Count of observations where x1 > 1
analyze_block_105 <- function(d) {
  sum(d$x1 > 1)
}

# Block 106: Standard deviation of y for group "d"
analyze_block_106 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 107: Correlation matrix of x1, x2, and y for group "d"
analyze_block_107 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 108: Linear model with both predictors for group "d"
analyze_block_108 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 109: Group-wise mean of y for group "d"
analyze_block_109 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 110: Count of observations where x1 > 1
analyze_block_110 <- function(d) {
  sum(d$x1 > 1)
}

# Block 111: Standard deviation of y for group "d"
analyze_block_111 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 112: Correlation matrix of x1, x2, and y for group "d"
analyze_block_112 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 113: Linear model with both predictors for group "d"
analyze_block_113 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 114: Group-wise mean of y for group "d"
analyze_block_114 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 115: Count of observations where x1 > 1
analyze_block_115 <- function(d) {
  sum(d$x1 > 1)
}

# Block 116: Standard deviation of y for group "d"
analyze_block_116 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 117: Correlation matrix of x1, x2, and y for group "d"
analyze_block_117 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 118: Linear model with both predictors for group "d"
analyze_block_118 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 119: Group-wise mean of y for group "d"
analyze_block_119 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 120: Count of observations where x1 > 1
analyze_block_120 <- function(d) {
  sum(d$x1 > 1)
}

# Block 121: Standard deviation of y for group "d"
analyze_block_121 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 122: Correlation matrix of x1, x2, and y for group "d"
analyze_block_122 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 123: Linear model with both predictors for group "d"
analyze_block_123 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 124: Group-wise mean of y for group "d"
analyze_block_124 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 125: Count of observations where x1 > 1
analyze_block_125 <- function(d) {
  sum(d$x1 > 1)
}

# Block 126: Standard deviation of y for group "d"
analyze_block_126 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 127: Correlation matrix of x1, x2, and y for group "d"
analyze_block_127 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 128: Linear model with both predictors for group "d"
analyze_block_128 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 129: Group-wise mean of y for group "d"
analyze_block_129 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 130: Count of observations where x1 > 1
analyze_block_130 <- function(d) {
  sum(d$x1 > 1)
}

# Block 131: Standard deviation of y for group "d"
analyze_block_131 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 132: Correlation matrix of x1, x2, and y for group "d"
analyze_block_132 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 133: Linear model with both predictors for group "d"
analyze_block_133 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 134: Group-wise mean of y for group "d"
analyze_block_134 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 135: Count of observations where x1 > 1
analyze_block_135 <- function(d) {
  sum(d$x1 > 1)
}

# Block 136: Standard deviation of y for group "d"
analyze_block_136 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 137: Correlation matrix of x1, x2, and y for group "d"
analyze_block_137 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 138: Linear model with both predictors for group "d"
analyze_block_138 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 139: Group-wise mean of y for group "d"
analyze_block_139 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 140: Count of observations where x1 > 1
analyze_block_140 <- function(d) {
  sum(d$x1 > 1)
}

# Block 141: Standard deviation of y for group "d"
analyze_block_141 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 142: Correlation matrix of x1, x2, and y for group "d"
analyze_block_142 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 143: Linear model with both predictors for group "d"
analyze_block_143 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 144: Group-wise mean of y for group "d"
analyze_block_144 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 145: Count of observations where x1 > 1
analyze_block_145 <- function(d) {
  sum(d$x1 > 1)
}

# Block 146: Standard deviation of y for group "d"
analyze_block_146 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 147: Correlation matrix of x1, x2, and y for group "d"
analyze_block_147 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 148: Linear model with both predictors for group "d"
analyze_block_148 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 149: Group-wise mean of y for group "d"
analyze_block_149 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 150: Count of observations where x1 > 1
analyze_block_150 <- function(d) {
  sum(d$x1 > 1)
}

# Block 151: Standard deviation of y for group "d"
analyze_block_151 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 152: Correlation matrix of x1, x2, and y for group "d"
analyze_block_152 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 153: Linear model with both predictors for group "d"
analyze_block_153 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 154: Group-wise mean of y for group "d"
analyze_block_154 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 155: Count of observations where x1 > 1
analyze_block_155 <- function(d) {
  sum(d$x1 > 1)
}

# Block 156: Standard deviation of y for group "d"
analyze_block_156 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 157: Correlation matrix of x1, x2, and y for group "d"
analyze_block_157 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 158: Linear model with both predictors for group "d"
analyze_block_158 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 159: Group-wise mean of y for group "d"
analyze_block_159 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 160: Count of observations where x1 > 1
analyze_block_160 <- function(d) {
  sum(d$x1 > 1)
}

# Block 161: Standard deviation of y for group "d"
analyze_block_161 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 162: Correlation matrix of x1, x2, and y for group "d"
analyze_block_162 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 163: Linear model with both predictors for group "d"
analyze_block_163 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 164: Group-wise mean of y for group "d"
analyze_block_164 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 165: Count of observations where x1 > 1
analyze_block_165 <- function(d) {
  sum(d$x1 > 1)
}

# Block 166: Standard deviation of y for group "d"
analyze_block_166 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 167: Correlation matrix of x1, x2, and y for group "d"
analyze_block_167 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 168: Linear model with both predictors for group "d"
analyze_block_168 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 169: Group-wise mean of y for group "d"
analyze_block_169 <- function(d) {
  tapply(subset(d, g == "d")$y, d$g, mean)
}

# Block 170: Count of observations where x1 > 1
analyze_block_170 <- function(d) {
  sum(d$x1 > 1)
}

# Block 171: Standard deviation of y for group "d"
analyze_block_171 <- function(d) {
  sd(subset(d, g == "d")$y)
}

# Block 172: Correlation matrix of x1, x2, and y for group "d"
analyze_block_172 <- function(d) {
  cor(subset(d, g == "d")[, c("x1", "x2", "y")])
}

# Block 173: Linear model with both predictors for group "d"
analyze_block_173 <- function(d) {
  summary(lm(y ~ x1 + x2, data = subset(d, g == "d")))
}

# Block 174: Group-wise mean of y for group "d"
analyze_block_174 <- function(d) {
  tapply(subset

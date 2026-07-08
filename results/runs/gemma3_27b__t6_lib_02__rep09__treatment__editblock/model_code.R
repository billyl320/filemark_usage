```r
# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  d <- data.frame(x1, x2, x3, y)
  return(d)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x3 + x1*x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x2 + x3 + x2*x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1^2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x2^2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x3^2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x1^2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x2 + x2^2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x3 + x3^2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1^2 + x2^2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x3 + x1^2 + x3^2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x2 + x3 + x2^2 + x3^2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[5, 1]
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[6, 1]
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[7, 1]
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[8, 1]
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[9, 1]
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[10, 1]
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[11, 1]
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[12, 1]
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[13, 1]
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[14, 1]
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[15, 1]
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[16, 1]
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[17, 1]
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[18, 1]
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[19, 1]
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[20, 1]
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[21, 1]
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[22, 1]
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[23, 1]
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[24, 1]
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[25, 1]
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[26, 1]
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[27, 1]
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[28, 1]
}

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[29, 1]
}

analyze_block_63 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[30, 1]
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[31, 1]
}

analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[32, 1]
}

analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[33, 1]
}

analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[34, 1]
}

analyze_block_68 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[35, 1]
}

analyze_block_69 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[36, 1]
}

analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[37, 1]
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[38, 1]
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[39, 1]
}

analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[40, 1]
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[41, 1]
}

analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[42, 1]
}

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[43, 1]
}

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[44, 1]
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[45, 1]
}

analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[46, 1]
}

analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[47, 1]
}

analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[48, 1]
}

analyze_block_82 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[49, 1]
}

analyze_block_83 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[50, 1]
}

analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[51, 1]
}

analyze_block_85 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[52, 1]
}

analyze_block_86 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[53, 1]
}

analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[54, 1]
}

analyze_block_88 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[55, 1]
}

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[56, 1]
}

analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[57, 1]
}

analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[58, 1]
}

analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[59, 1]
}

analyze_block_93 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[60, 1]
}

analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[61, 1]
}

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[62, 1]
}

analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[63, 1]
}

analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[64, 1]
}

analyze_block_98 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[65, 1]
}

analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[66, 1]
}

analyze_block_100 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[67, 1]
}


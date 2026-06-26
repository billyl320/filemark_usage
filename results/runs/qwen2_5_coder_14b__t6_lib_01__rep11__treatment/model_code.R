# ---- data generation ----

make_data <- function() {
  d <- list(
    x1 = rnorm(100),
    x2 = rnorm(100, mean = 5, sd = 2),
    y = rnorm(100, mean = 3, sd = 1.5),
    g = sample(c("A", "B"), 100, replace = TRUE)
  )
  return(d)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  # [block 1]
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  # [block 2]
  cor(d$x1, d$y)
}

analyze_block_3 <- function(d) {
  # [block 3]
  t.test(d$y ~ d$g)$p.value
}

analyze_block_4 <- function(d) {
  # [block 4]
  lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_5 <- function(d) {
  # [block 5]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_6 <- function(d) {
  # [block 6]
  sd(d$x3, na.rm = TRUE)
}

analyze_block_7 <- function(d) {
  # [block 7]
  quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_8 <- function(d) {
  # [block 8]
  var(d$x1)
}

analyze_block_9 <- function(d) {
  # [block 9]
  range(d$x2)
}

analyze_block_10 <- function(d) {
  # [block 10]
  sum(d$y > mean(d$y))
}

analyze_block_11 <- function(d) {
  # [block 11]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_12 <- function(d) {
  # [block 12]
  lm(y ~ x1, data = d)$coefficients
}

analyze_block_13 <- function(d) {
  # [block 13]
  cor(d$x1, d$x2)
}

analyze_block_14 <- function(d) {
  # [block 14]
  sd(d$y)
}

analyze_block_15 <- function(d) {
  # [block 15]
  mean(d$g == "A")
}

analyze_block_16 <- function(d) {
  # [block 16]
  t.test(d$x2 ~ d$g)$p.value
}

analyze_block_17 <- function(d) {
  # [block 17]
  lm(y ~ x2, data = d)$coefficients
}

analyze_block_18 <- function(d) {
  # [block 18]
  cor(d$x2, d$y)
}

analyze_block_19 <- function(d) {
  # [block 19]
  var(d$x2)
}

analyze_block_20 <- function(d) {
  # [block 20]
  range(d$x1)
}

analyze_block_21 <- function(d) {
  # [block 21]
  sum(d$y > median(d$y))
}

analyze_block_22 <- function(d) {
  # [block 22]
  t.test(d$g == "A")$p.value
}

analyze_block_23 <- function(d) {
  # [block 23]
  lm(y ~ g, data = d)$coefficients
}

analyze_block_24 <- function(d) {
  # [block 24]
  cor(d$x1, d$g)
}

analyze_block_25 <- function(d) {
  # [block 25]
  sd(d$x1)
}

analyze_block_26 <- function(d) {
  # [block 26]
  mean(d$y > quantile(d$y, probs = 0.75))
}

analyze_block_27 <- function(d) {
  # [block 27]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_28 <- function(d) {
  # [block 28]
  lm(y ~ x1, data = d)$coefficients
}

analyze_block_29 <- function(d) {
  # [block 29]
  cor(d$x1, d$y)
}

analyze_block_30 <- function(d) {
  # [block 30]
  var(d$y)
}

analyze_block_31 <- function(d) {
  # [block 31]
  range(d$g == "A")
}

analyze_block_32 <- function(d) {
  # [block 32]
  sum(d$x1 > mean(d$x1))
}

analyze_block_33 <- function(d) {
  # [block 33]
  t.test(d$x2 ~ d$g)$p.value
}

analyze_block_34 <- function(d) {
  # [block 34]
  lm(y ~ x2, data = d)$coefficients
}

analyze_block_35 <- function(d) {
  # [block 35]
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_36 <- function(d) {
  # [block 36]
  t.test(d$y ~ d$g)$p.value
}

analyze_block_37 <- function(d) {
  # [block 37]
  lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_38 <- function(d) {
  # [block 38]
  cor(d$x1, d$y)
}

analyze_block_39 <- function(d) {
  # [block 39]
  var(d$x1)
}

analyze_block_40 <- function(d) {
  # [block 40]
  range(d$x2)
}

analyze_block_41 <- function(d) {
  # [block 41]
  sum(d$y > mean(d$y))
}

analyze_block_42 <- function(d) {
  # [block 42]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_43 <- function(d) {
  # [block 43]
  lm(y ~ x1, data = d)$coefficients
}

analyze_block_44 <- function(d) {
  # [block 44]
  cor(d$x1, d$x2)
}

analyze_block_45 <- function(d) {
  # [block 45]
  sd(d$y)
}

analyze_block_46 <- function(d) {
  # [block 46]
  mean(d$g == "A")
}

analyze_block_47 <- function(d) {
  # [block 47]
  t.test(d$x2 ~ d$g)$p.value
}

analyze_block_48 <- function(d) {
  # [block 48]
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

analyze_block_49 <- function(d) {
  # [block 49]
  lm(y ~ x2, data = d)$coefficients
}

analyze_block_50 <- function(d) {
  # [block 50]
  cor(d$x2, d$y)
}

analyze_block_51 <- function(d) {
  # [block 51]
  var(d$x2)
}

analyze_block_52 <- function(d) {
  # [block 52]
  range(d$x1)
}

analyze_block_53 <- function(d) {
  # [block 53]
  sum(d$y > median(d$y))
}

analyze_block_54 <- function(d) {
  # [block 54]
  t.test(d$g == "A")$p.value
}

analyze_block_55 <- function(d) {
  # [block 55]
  lm(y ~ g, data = d)$coefficients
}

analyze_block_56 <- function(d) {
  # [block 56]
  cor(d$x1, d$g)
}

analyze_block_57 <- function(d) {
  # [block 57]
  sd(d$x1)
}

analyze_block_58 <- function(d) {
  # [block 58]
  mean(d$y > quantile(d$y, probs = 0.75))
}

analyze_block_59 <- function(d) {
  # [block 59]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_60 <- function(d) {
  # [block 60]
  lm(y ~ x1, data = d)$coefficients
}

analyze_block_61 <- function(d) {
  # [block 61]
  cor(d$x1, d$y)
}

analyze_block_62 <- function(d) {
  # [block 62]
  var(d$y)
}

analyze_block_63 <- function(d) {
  # [block 63]
  range(d$g == "A")
}

analyze_block_64 <- function(d) {
  # [block 64]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

analyze_block_65 <- function(d) {
  # [block 65]
  t.test(d$y ~ d$g)$p.value
}

analyze_block_66 <- function(d) {
  # [block 66]
  lm(y ~ x2, data = d)$coefficients
}

analyze_block_67 <- function(d) {
  # [block 67]
  cor(d$x2, d$y)
}

analyze_block_68 <- function(d) {
  # [block 68]
  var(d$x1)
}

analyze_block_69 <- function(d) {
  # [block 69]
  range(d$x2)
}

analyze_block_70 <- function(d) {
  # [block 70]
  sum(d$y > mean(d$y))
}

analyze_block_71 <- function(d) {
  # [block 71]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_72 <- function(d) {
  # [block 72]
  lm(y ~ x1, data = d)$coefficients
}

analyze_block_73 <- function(d) {
  # [block 73]
  cor(d$x1, d$x2)
}

analyze_block_74 <- function(d) {
  # [block 74]
  sd(d$y)
}

analyze_block_75 <- function(d) {
  # [block 75]
  mean(d$g == "A")
}

analyze_block_76 <- function(d) {
  # [block 76]
  t.test(d$x2 ~ d$g)$p.value
}

analyze_block_77 <- function(d) {
  # [block 77]
  lm(y ~ x2, data = d)$coefficients
}

analyze_block_78 <- function(d) {
  # [block 78]
  cor(d$x2, d$y)
}

analyze_block_79 <- function(d) {
  # [block 79]
  var(d$x2)
}

analyze_block_80 <- function(d) {
  # [block 80]
  range(d$x1)
}

analyze_block_81 <- function(d) {
  # [block 81]
  sum(d$y > median(d$y))
}

analyze_block_82 <- function(d) {
  # [block 82]
  t.test(d$g == "A")$p.value
}

analyze_block_83 <- function(d) {
  # [block 83]
  lm(y ~ g, data = d)$coefficients
}

analyze_block_84 <- function(d) {
  # [block 84]
  cor(d$x1, d$g)
}

analyze_block_85 <- function(d) {
  # [block 85]
  sd(d$x1)
}

analyze_block_86 <- function(d) {
  # [block 86]
  mean(d$y > quantile(d$y, probs = 0.75))
}

analyze_block_87 <- function(d) {
  # [block 87]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_88 <- function(d) {
  # [block 88]
  lm(y ~ x1, data = d)$coefficients
}

analyze_block_89 <- function(d) {
  # [block 89]
  cor(d$x1, d$y)
}

analyze_block_90 <- function(d) {
  # [block 90]
  var(d$y)
}

analyze_block_91 <- function(d) {
  # [block 91]
  range(d$g == "A")
}

analyze_block_92 <- function(d) {
  # [block 92]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

analyze_block_93 <- function(d) {
  # [block 93]
  t.test(d$y ~ d$g)$p.value
}

analyze_block_94 <- function(d) {
  # [block 94]
  lm(y ~ x2, data = d)$coefficients
}

analyze_block_95 <- function(d) {
  # [block 95]
  cor(d$x2, d$y)
}

analyze_block_96 <- function(d) {
  # [block 96]
  var(d$x1)
}

analyze_block_97 <- function(d) {
  # [block 97]
  range(d$x2)
}

analyze_block_98 <- function(d) {
  # [block 98]
  sum(d$y > mean(d$y))
}

analyze_block_99 <- function(d) {
  # [block 99]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_100 <- function(d) {
  # [block 100]
  lm(y ~ x1, data = d)$coefficients
}

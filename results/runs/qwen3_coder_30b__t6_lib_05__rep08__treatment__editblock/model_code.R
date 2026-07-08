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

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 1]
}
analyze_block_2 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 2]
}
analyze_block_3 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 3]
}
analyze_block_4 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 4]
}
analyze_block_5 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 5]
}
analyze_block_6 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 6]
}
analyze_block_7 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 7]
}
analyze_block_8 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 8]
}
analyze_block_9 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 9]
}
analyze_block_10 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 10]
}
analyze_block_11 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 11]
}
analyze_block_12 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 12]
}
analyze_block_13 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 13]
}
analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 14]
}
analyze_block_15 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 15]
}
analyze_block_16 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 16]
}
analyze_block_17 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 17]
}
analyze_block_18 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 18]
}
analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 19]
}
analyze_block_20 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 20]
}
analyze_block_21 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 21]
}
analyze_block_22 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 22]
}
analyze_block_23 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 23]
}
analyze_block_24 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 24]
}
analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 25]
}
analyze_block_26 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 26]
}
analyze_block_27 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 27]
}
analyze_block_28 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 28]
}
analyze_block_29 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 29]
}
analyze_block_30 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 30]
}
analyze_block_31 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 31]
}
analyze_block_32 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 32]
}
analyze_block_33 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 33]
}
analyze_block_34 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 34]
}
analyze_block_35 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 35]
}
analyze_block_36 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 36]
}
analyze_block_37 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 37]
}
analyze_block_38 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 38]
}
analyze_block_39 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 39]
}
analyze_block_40 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 40]
}
analyze_block_41 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 41]
}
analyze_block_42 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 42]
}
analyze_block_43 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 43]
}
analyze_block_44 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 44]
}
analyze_block_45 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 45]
}
analyze_block_46 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 46]
}
analyze_block_47 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 47]
}
analyze_block_48 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 48]
}
analyze_block_49 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 49]
}
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 50]
}
analyze_block_51 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 51]
}
analyze_block_52 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 52]
}
analyze_block_53 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 53]
}
analyze_block_54 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 54]
}
analyze_block_55 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 55]
}
analyze_block_56 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 56]
}
analyze_block_57 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 57]
}
analyze_block_58 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 58]
}
analyze_block_59 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 59]
}
analyze_block_60 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 60]
}
analyze_block_61 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 61]
}
analyze_block_62 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 62]
}
analyze_block_63 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 63]
}
analyze_block_64 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 64]
}
analyze_block_65 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 65]
}
analyze_block_66 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 66]
}
analyze_block_67 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 67]
}
analyze_block_68 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 68]
}
analyze_block_69 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 69]
}
analyze_block_70 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 70]
}
analyze_block_71 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 71]
}
analyze_block_72 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 72]
}
analyze_block_73 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 73]
}
analyze_block_74 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 74]
}
analyze_block_75 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 75]
}
analyze_block_76 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 76]
}
analyze_block_77 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 77]
}
analyze_block_78 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 78]
}
analyze_block_79 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 79]
}
analyze_block_80 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 80]
}
analyze_block_81 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 81]
}
analyze_block_82 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 82]
}
analyze_block_83 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 83]
}
analyze_block_84 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 84]
}
analyze_block_85 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 85]
}
analyze_block_86 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 86]
}
analyze_block_87 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 87]
}
analyze_block_88 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 88]
}
analyze_block_89 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 89]
}
analyze_block_90 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 90]
}
analyze_block_91 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 91]
}
analyze_block_92 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 92]
}
analyze_block_93 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 93]
}
analyze_block_94 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 94]
}
analyze_block_95 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 95]
}
analyze_block_96 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 96]
}
analyze_block_97 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 97]
}
analyze_block_98 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 98]
}
analyze_block_99 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 99]
}
analyze_block_100 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 100]
}

# ---- driver ----
d <- make_data()
results <- list()
for (i in 1:100) {
  results[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}

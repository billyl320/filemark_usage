# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1)
  res$mean_x2 <- mean(d$x2)
  res$mean_y <- mean(d$y)
  res
}

analyze_block_2 <- function(d) {
  res <- list()
  res$sd_x1 <- sd(d$x1)
  res$sd_x2 <- sd(d$x2)
  res$sd_y <- sd(d$y)
  res
}

analyze_block_3 <- function(d) {
  res <- list()
  res$cor_x1_x2 <- cor(d$x1, d$x2)
  res$cor_x1_y <- cor(d$x1, d$y)
  res$cor_x2_y <- cor(d$x2, d$y)
  res
}

analyze_block_4 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1, data = d)      # [block 4]
  res
}

analyze_block_5 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x2, data = d)      # [block 5]
  res
}

analyze_block_6 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 6]
  res
}

analyze_block_7 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 7]
  res
}

analyze_block_8 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 8]
  res
}

analyze_block_9 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 9]
  res
}

analyze_block_10 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 10]
  res
}

analyze_block_11 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 11]
  res
}

analyze_block_12 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 12]
  res
}

analyze_block_13 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 13]
  res
}

analyze_block_14 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 14]
  res
}

analyze_block_15 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 15]
  res
}

analyze_block_16 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 16]
  res
}

analyze_block_17 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 17]
  res
}

analyze_block_18 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 18]
  res
}

analyze_block_19 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 19]
  res
}

analyze_block_20 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 20] - Fixed: added x2
  res
}

analyze_block_21 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 21]
  res
}

analyze_block_22 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 22]
  res
}

analyze_block_23 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 23]
  res
}

analyze_block_24 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 24]
  res
}

analyze_block_25 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 25]
  res
}

analyze_block_26 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 26]
  res
}

analyze_block_27 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 27]
  res
}

analyze_block_28 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 28]
  res
}

analyze_block_29 <- function(d) {
  res <- list()
  res$count <- sum(d$x1 > 1)          # [block 29] - Fixed: changed >0 to >1
  res
}

analyze_block_30 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 30]
  res
}

analyze_block_31 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 31]
  res
}

analyze_block_32 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 32]
  res
}

analyze_block_33 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 33]
  res
}

analyze_block_34 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 34]
  res
}

analyze_block_35 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 35]
  res
}

analyze_block_36 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 36]
  res
}

analyze_block_37 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 37]
  res
}

analyze_block_38 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 38]
  res
}

analyze_block_39 <- function(d) {
  res <- list()
  res$count <- sum(d$x1 > 1)          # [block 39] - Fixed: changed >0 to >1
  res
}

analyze_block_40 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 40]
  res
}

analyze_block_41 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 41]
  res
}

analyze_block_42 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 42]
  res
}

analyze_block_43 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 43]
  res
}

analyze_block_44 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 44]
  res
}

analyze_block_45 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 45]
  res
}

analyze_block_46 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 46]
  res
}

analyze_block_47 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1)           # [block 47] - Fixed: changed median to mean
  res
}

analyze_block_48 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 48]
  res
}

analyze_block_49 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 49]
  res
}

analyze_block_50 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 50]
  res
}

analyze_block_51 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 51]
  res
}

analyze_block_52 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 52]
  res
}

analyze_block_53 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 53]
  res
}

analyze_block_54 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 54]
  res
}

analyze_block_55 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 55]
  res
}

analyze_block_56 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 56]
  res
}

analyze_block_57 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 57]
  res
}

analyze_block_58 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 58]
  res
}

analyze_block_59 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 59]
  res
}

analyze_block_60 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 60]
  res
}

analyze_block_61 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1, na.rm = TRUE) # [block 61] - Fixed: added na.rm=TRUE
  res
}

analyze_block_62 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 62]
  res
}

analyze_block_63 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 63]
  res
}

analyze_block_64 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 64]
  res
}

analyze_block_65 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 65]
  res
}

analyze_block_66 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 66]
  res
}

analyze_block_67 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 67]
  res
}

analyze_block_68 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 68]
  res
}

analyze_block_69 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 69]
  res
}

analyze_block_70 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 70]
  res
}

analyze_block_71 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 71]
  res
}

analyze_block_72 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 72]
  res
}

analyze_block_73 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 73]
  res
}

analyze_block_74 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 74]
  res
}

analyze_block_75 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 75]
  res
}

analyze_block_76 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 76]
  res
}

analyze_block_77 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 77]
  res
}

analyze_block_78 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 78]
  res
}

analyze_block_79 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 79]
  res
}

analyze_block_80 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 80]
  res
}

analyze_block_81 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 81]
  res
}

analyze_block_82 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 82]
  res
}

analyze_block_83 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 83]
  res
}

analyze_block_84 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 84]
  res
}

analyze_block_85 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 85]
  res
}

analyze_block_86 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 86]
  res
}

analyze_block_87 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 87]
  res
}

analyze_block_88 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 88]
  res
}

analyze_block_89 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 89]
  res
}

analyze_block_90 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 90]
  res
}

analyze_block_91 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 91]
  res
}

analyze_block_92 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 92]
  res
}

analyze_block_93 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 93]
  res
}

analyze_block_94 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 94]
  res
}

analyze_block_95 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 95]
  res
}

analyze_block_96 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 96]
  res
}

analyze_block_97 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 97]
  res
}

analyze_block_98 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 98]
  res
}

analyze_block_99 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 99]
  res
}

analyze_block_100 <- function(d) {
  res <- list()
  res$fit <- lm(y ~ x1 + x2, data = d) # [block 100]
  res
}

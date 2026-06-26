# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + x4 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, x4, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  summary(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  summary(d$x3)
}

analyze_block_10 <- function(d) {
  sd(d$x3)
}

analyze_block_11 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_12 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_13 <- function(d) {
  summary(d$x4)
}

analyze_block_14 <- function(d) {
  sd(d$x4)
}

analyze_block_15 <- function(d) {
  hist(d$x4, breaks = 10)
}

analyze_block_16 <- function(d) {
  cor(d$x4, d$y)
}

analyze_block_17 <- function(d) {
  summary(d$y)
}

analyze_block_18 <- function(d) {
  sd(d$y)
}

analyze_block_19 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_20 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_21 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_22 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_23 <- function(d) {
  plot(d$x4, d$y)
}

analyze_block_24 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_25 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_26 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_27 <- function(d) {
  lm(y ~ x4, data = d)
}

analyze_block_28 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_29 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_30 <- function(d) {
  lm(y ~ x1 + x4, data = d)
}

analyze_block_31 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_32 <- function(d) {
  lm(y ~ x2 + x4, data = d)
}

analyze_block_33 <- function(d) {
  lm(y ~ x3 + x4, data = d)
}

analyze_block_34 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_35 <- function(d) {
  lm(y ~ x1 + x2 + x4, data = d)
}

analyze_block_36 <- function(d) {
  lm(y ~ x1 + x3 + x4, data = d)
}

analyze_block_37 <- function(d) {
  lm(y ~ x2 + x3 + x4, data = d)
}

analyze_block_38 <- function(d) {
  lm(y ~ x1 + x2 + x3 + x4, data = d)
}

analyze_block_39 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_40 <- function(d) {
  sum(d$x2 > 1)
}

analyze_block_41 <- function(d) {
  sum(d$x3 > 1)
}

analyze_block_42 <- function(d) {
  sum(d$x4 > 1)
}

analyze_block_43 <- function(d) {
  sum(d$y > 1)
}

analyze_block_44 <- function(d) {
  mean(d$x1[d$x1 > 1])
}

analyze_block_45 <- function(d) {
  mean(d$x2[d$x2 > 1])
}

analyze_block_46 <- function(d) {
  mean(d$x3[d$x3 > 1])
}

analyze_block_47 <- function(d) {
  mean(d$x4[d$x4 > 1])
}

analyze_block_48 <- function(d) {
  mean(d$y[d$y > 1])
}

analyze_block_49 <- function(d) {
  sd(d$x1[d$x1 > 1])
}

analyze_block_50 <- function(d) {
  sd(d$x2[d$x2 > 1])
}

analyze_block_51 <- function(d) {
  sd(d$x3[d$x3 > 1])
}

analyze_block_52 <- function(d) {
  sd(d$x4[d$x4 > 1])
}

analyze_block_53 <- function(d) {
  sd(d$y[d$y > 1])
}

analyze_block_54 <- function(d) {
  plot(d$x1[d$x1 > 1], d$y[d$y > 1])
}

analyze_block_55 <- function(d) {
  plot(d$x2[d$x2 > 1], d$y[d$y > 1])
}

analyze_block_56 <- function(d) {
  plot(d$x3[d$x3 > 1], d$y[d$y > 1])
}

analyze_block_57 <- function(d) {
  plot(d$x4[d$x4 > 1], d$y[d$y > 1])
}

analyze_block_58 <- function(d) {
  lm(y ~ x1, data = d[d$x1 > 1, ])
}

analyze_block_59 <- function(d) {
  lm(y ~ x2, data = d[d$x2 > 1, ])
}

analyze_block_60 <- function(d) {
  lm(y ~ x3, data = d[d$x3 > 1, ])
}

analyze_block_61 <- function(d) {
  lm(y ~ x4, data = d[d$x4 > 1, ])
}

analyze_block_62 <- function(d) {
  lm(y ~ x1 + x2, data = d[d$x1 > 1, ])
}

analyze_block_63 <- function(d) {
  lm(y ~ x1 + x3, data = d[d$x1 > 1, ])
}

analyze_block_64 <- function(d) {
  lm(y ~ x1 + x4, data = d[d$x1 > 1, ])
}

analyze_block_65 <- function(d) {
  lm(y ~ x2 + x3, data = d[d$x2 > 1, ])
}

analyze_block_66 <- function(d) {
  lm(y ~ x2 + x4, data = d[d$x2 > 1, ])
}

analyze_block_67 <- function(d) {
  lm(y ~ x3 + x4, data = d[d$x3 > 1, ])
}

analyze_block_68 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d[d$x1 > 1, ])
}

analyze_block_69 <- function(d) {
  lm(y ~ x1 + x2 + x4, data = d[d$x1 > 1, ])
}

analyze_block_70 <- function(d) {
  lm(y ~ x1 + x3 + x4, data = d[d$x1 > 1, ])
}

analyze_block_71 <- function(d) {
  lm(y ~ x2 + x3 + x4, data = d[d$x2 > 1, ])
}

analyze_block_72 <- function(d) {
  lm(y ~ x1 + x2 + x3 + x4, data = d[d$x1 > 1, ])
}

analyze_block_73 <- function(d) {
  aggregate(y ~ x4, data = d, FUN = mean)
}

analyze_block_74 <- function(d) {
  aggregate(y ~ x4, data = d, FUN = sd)
}

analyze_block_75 <- function(d) {
  aggregate(y ~ x4, data = d, FUN = length)
}

analyze_block_76 <- function(d) {
  # Changed to mean instead of median
  mean(d$y)
}

analyze_block_77 <- function(d) {
  # Changed to mean instead of median
  mean(d$x1)
}

analyze_block_78 <- function(d) {
  # Changed to mean instead of median
  mean(d$x2)
}

analyze_block_79 <- function(d) {
  # Changed to mean instead of median
  mean(d$x3)
}

analyze_block_80 <- function(d) {
  # Changed to mean instead of median
  mean(d$x4)
}

analyze_block_81 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_82 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_83 <- function(d) {
  lm(y ~ x1 + x4, data = d)
}

analyze_block_84 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_85 <- function(d) {
  lm(y ~ x2 + x4, data = d)
}

analyze_block_86 <- function(d) {
  lm(y ~ x3 + x4, data = d)
}

analyze_block_87 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_88 <- function(d) {
  lm(y ~ x1 + x2 + x4, data = d)
}

analyze_block_89 <- function(d) {
  lm(y ~ x1 + x3 + x4, data = d)
}

analyze_block_90 <- function(d) {
  lm(y ~ x2 + x3 + x4, data = d)
}

analyze_block_91 <- function(d) {
  lm(y ~ x1 + x2 + x3 + x4, data = d)
}

analyze_block_92 <- function(d) {
  # Changed to mean instead of median
  mean(d$x3[d$x3 > 0])
}

analyze_block_93 <- function(d) {
  # Changed to mean instead of median
  mean(d$x4[d$x4 > 0])
}

analyze_block_94 <- function(d) {
  # Changed to mean instead of median
  mean(d$y[d$y > 0])
}

analyze_block_95 <- function(d) {
  lm(y ~ x1 + x2 + x3 + x4, data = d)
}

analyze_block_96 <- function(d) {
  # Changed to mean instead of median
  mean(d$x1[d$x1 < 0])
}

analyze_block_97 <- function(d) {
  # Changed to mean instead of median
  mean(d$x2[d$x2 < 0])
}

analyze_block_98 <- function(d) {
  # Changed to mean instead of median
  mean(d$x3[d$x3 < 0])
}

analyze_block_99 <- function(d) {
  # Changed to mean instead of median
  mean(d$x4[d$x4 < 0])
}

analyze_block_100 <- function(d) {
  # Changed to mean instead of median
  mean(d$y[d$y < 0])
}

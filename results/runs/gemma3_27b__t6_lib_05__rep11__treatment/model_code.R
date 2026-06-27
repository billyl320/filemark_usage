# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  sd(d$x1)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1,1]
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_4 <- function(d) {
  mean(d$x3)
}

analyze_block_5 <- function(d) {
  sd(d$y)
}

analyze_block_6 <- function(d) {
  n <- nrow(d)
  sum(d$x1 > 0) / n
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_9 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  mean(d$x1)
}

analyze_block_11 <- function(d) {
  sd(d$x3)
}

analyze_block_12 <- function(d) {
  n <- nrow(d)
  sum(d$x2 > 0) / n
}

analyze_block_13 <- function(d) {
  sd(d$y)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_15 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_16 <- function(d) {
  mean(d$x2)
}

analyze_block_17 <- function(d) {
  sd(d$x1)
}

analyze_block_18 <- function(d) {
  n <- nrow(d)
  sum(d$x3 > 0) / n
}

analyze_block_19 <- function(d) {
  sd(d$x3)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[3,1]
}

analyze_block_21 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_22 <- function(d) {
  mean(d$y)
}

analyze_block_23 <- function(d) {
  sd(d$y)
}

analyze_block_24 <- function(d) {
  n <- nrow(d)
  sum(d$x1 > 0) / n
}

analyze_block_25 <- function(d) {
  sd(d$x2)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_27 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_28 <- function(d) {
  mean(d$x3)
}

analyze_block_29 <- function(d) {
  sd(d$x1)
}

analyze_block_30 <- function(d) {
  n <- nrow(d)
  sum(d$x2 > 0) / n
}

analyze_block_31 <- function(d) {
  sd(d$y)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1,1]
}

analyze_block_33 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_34 <- function(d) {
  mean(d$x1)
}

analyze_block_35 <- function(d) {
  sd(d$x3)
}

analyze_block_36 <- function(d) {
  n <- nrow(d)
  sum(d$x3 > 0) / n
}

analyze_block_37 <- function(d) {
  sd(d$x2)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_39 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_40 <- function(d) {
  mean(d$y)
}

analyze_block_41 <- function(d) {
  sd(d$x1)
}

analyze_block_42 <- function(d) {
  n <- nrow(d)
  sum(d$x1 > 0) / n
}

analyze_block_43 <- function(d) {
  sd(d$y)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_45 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_46 <- function(d) {
  mean(d$x2)
}

analyze_block_47 <- function(d) {
  sd(d$x3)
}

analyze_block_48 <- function(d) {
  n <- nrow(d)
  sum(d$x2 > 0) / n
}

analyze_block_49 <- function(d) {
  sd(d$x1)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  mean(z)
}

analyze_block_51 <- function(d) {
  sd(d$y)
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_53 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_54 <- function(d) {
  mean(d$x3)
}

analyze_block_55 <- function(d) {
  sd(d$x1)
}

analyze_block_56 <- function(d) {
  n <- nrow(d)
  sum(d$x2 > 0) / n
}

analyze_block_57 <- function(d) {
  sd(d$y)
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1,1]
}

analyze_block_59 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_60 <- function(d) {
  mean(d$x1)
}

analyze_block_61 <- function(d) {
  sd(d$x3)
}

analyze_block_62 <- function(d) {
  n <- nrow(d)
  sum(d$x3 > 0) / n
}

analyze_block_63 <- function(d) {
  sd(d$x2)
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_65 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_66 <- function(d) {
  mean(d$y)
}

analyze_block_67 <- function(d) {
  sd(d$x1)
}

analyze_block_68 <- function(d) {
  n <- nrow(d)
  sum(d$x1 > 0) / n
}

analyze_block_69 <- function(d) {
  sd(d$y)
}

analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_71 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_72 <- function(d) {
  mean(d$x2)
}

analyze_block_73 <- function(d) {
  sd(d$x3)
}

analyze_block_74 <- function(d) {
  n <- nrow(d)
  sum(d$x2 > 0) / n
}

analyze_block_75 <- function(d) {
  sd(d$x1)
}

analyze_block_76 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sd(z)
}

analyze_block_77 <- function(d) {
  sd(d$y)
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_79 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_80 <- function(d) {
  mean(d$x3)
}

analyze_block_81 <- function(d) {
  sd(d$x1)
}

analyze_block_82 <- function(d) {
  n <- nrow(d)
  sum(d$x2 > 0) / n
}

analyze_block_83 <- function(d) {
  sd(d$y)
}

analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1,1]
}

analyze_block_85 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_86 <- function(d) {
  mean(d$x1)
}

analyze_block_87 <- function(d) {
  sd(d$x3)
}

analyze_block_88 <- function(d) {
  n <- nrow(d)
  sum(d$x3 > 0) / n
}

analyze_block_89 <- function(d) {
  sd(d$x2)
}

analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_91 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_92 <- function(d) {
  mean(d$y)
}

analyze_block_93 <- function(d) {
  sd(d$x1)
}

analyze_block_94 <- function(d) {
  n <- nrow(d)
  sum(d$x1 > 1) / n
}

analyze_block_95 <- function(d) {
  sd(d$y)
}

analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_97 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_98 <- function(d) {
  mean(d$x2)
}

analyze_block_99 <- function(d) {
  sd(d$x3)
}

analyze_block_100 <- function(d) {
  n <- nrow(d)
  sum(d$x2 > 1) / n
}

# ---- main ----
d <- make_data()

# Example usage:
# result <- analyze_block_1(d)
# print(result)

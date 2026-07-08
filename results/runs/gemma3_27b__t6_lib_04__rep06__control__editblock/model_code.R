# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2 + 1.5*x1 - 0.8*x2 + 0.5*x3 + rnorm(n, 0, 1)
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3)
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
  table(d$x3)
}

analyze_block_5 <- function(d) {
  mean(d$x1[d$x3 == 1])
}

analyze_block_6 <- function(d) {
  sd(d$x1[d$x3 == 1])
}

analyze_block_7 <- function(d) {
  cor(d$x1[d$x3 == 1], d$y[d$x3 == 1])
}

analyze_block_8 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_9 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_10 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 3]
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 3]
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 3]
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[3, 3]
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[4, 3]
}

analyze_block_16 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_17 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_18 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_19 <- function(d) {
  hist(d$y)
}

analyze_block_20 <- function(d) {
  hist(d$x1)
}

analyze_block_21 <- function(d) {
  hist(d$x2)
}

analyze_block_22 <- function(d) {
  boxplot(d$y ~ d$x3)
}

analyze_block_23 <- function(d) {
  boxplot(d$x1 ~ d$x3)
}

analyze_block_24 <- function(d) {
  boxplot(d$x2 ~ d$x3)
}

analyze_block_25 <- function(d) {
  mean(d$y)
}

analyze_block_26 <- function(d) {
  sd(d$y)
}

analyze_block_27 <- function(d) {
  mean(d$x1)
}

analyze_block_28 <- function(d) {
  sd(d$x1)
}

analyze_block_29 <- function(d) {
  mean(d$x2)
}

analyze_block_30 <- function(d) {
  sd(d$x2)
}

analyze_block_31 <- function(d) {
  mean(d$x3)
}

analyze_block_32 <- function(d) {
  sd(d$x3)
}

analyze_block_33 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_34 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_35 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_36 <- function(d) {
  nrow(d)
}

analyze_block_37 <- function(d) {
  sum(d$x3)
}

analyze_block_38 <- function(d) {
  mean(d$y[d$x3 == 1])
}

analyze_block_39 <- function(d) {
  mean(d$y[d$x3 == 0])
}

analyze_block_40 <- function(d) {
  sd(d$y[d$x3 == 1])
}

analyze_block_41 <- function(d) {
  sd(d$y[d$x3 == 0])
}

analyze_block_42 <- function(d) {
  lm(y ~ x1, data = d)$coefficients[2]
}

analyze_block_43 <- function(d) {
  lm(y ~ x2, data = d)$coefficients[2]
}

analyze_block_44 <- function(d) {
  lm(y ~ x3, data = d)$coefficients[2]
}

analyze_block_45 <- function(d) {
  lm(y ~ x1 + x2, data = d)$coefficients[2]
}

analyze_block_46 <- function(d) {
  lm(y ~ x1 + x2, data = d)$coefficients[3]
}

analyze_block_47 <- function(d) {
  lm(y ~ x1 + x3, data = d)$coefficients[2]
}

analyze_block_48 <- function(d) {
  lm(y ~ x1 + x3, data = d)$coefficients[3]
}

analyze_block_49 <- function(d) {
  lm(y ~ x2 + x3, data = d)$coefficients[2]
}

analyze_block_50 <- function(d) {
  lm(y ~ x2 + x3, data = d)$coefficients[3]
}

analyze_block_51 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x3, mean)
}

analyze_block_52 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_53 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

analyze_block_54 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_55 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_56 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_57 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 3]
}

analyze_block_58 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[3, 3]
}

analyze_block_59 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[4, 3]
}

analyze_block_60 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_61 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_62 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_63 <- function(d) {
  hist(d$y)
}

analyze_block_64 <- function(d) {
  hist(d$x1)
}

analyze_block_65 <- function(d) {
  hist(d$x2)
}

analyze_block_66 <- function(d) {
  boxplot(d$y ~ d$x3)
}

analyze_block_67 <- function(d) {
  boxplot(d$x1 ~ d$x3)
}

analyze_block_68 <- function(d) {
  boxplot(d$x2 ~ d$x3)
}

analyze_block_69 <- function(d) {
  mean(d$y)
}

analyze_block_70 <- function(d) {
  sd(d$y)
}

analyze_block_71 <- function(d) {
  mean(d$x1)
}

analyze_block_72 <- function(d) {
  sd(d$x1)
}

analyze_block_73 <- function(d) {
  mean(d$x2)
}

analyze_block_74 <- function(d) {
  sd(d$x2)
}

analyze_block_75 <- function(d) {
  mean(d$x3)
}

analyze_block_76 <- function(d) {
  sd(d$x3)
}

analyze_block_77 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_78 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_79 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_80 <- function(d) {
  nrow(d)
}

analyze_block_81 <- function(d) {
  sum(d$x3)
}

analyze_block_82 <- function(d) {
  mean(d$y[d$x3 == 1])
}

analyze_block_83 <- function(d) {
  mean(d$y[d$x3 == 0])
}

analyze_block_84 <- function(d) {
  sd(d$y[d$x3 == 1])
}

analyze_block_85 <- function(d) {
  sd(d$y[d$x3 == 0])
}

analyze_block_86 <- function(d) {
  lm(y ~ x1, data = d)$coefficients[2]
}

analyze_block_87 <- function(d) {
  lm(y ~ x2, data = d)$coefficients[2]
}

analyze_block_88 <- function(d) {
  lm(y ~ x3, data = d)$coefficients[2]
}

analyze_block_89 <- function(d) {
  lm(y ~ x1 + x2, data = d)$coefficients[2]
}

analyze_block_90 <- function(d) {
  lm(y ~ x1 + x2, data = d)$coefficients[3]
}

analyze_block_91 <- function(d) {
  lm(y ~ x1 + x3, data = d)$coefficients[2]
}

analyze_block_92 <- function(d) {
  lm(y ~ x1 + x3, data = d)$coefficients[3]
}

analyze_block_93 <- function(d) {
  lm(y ~ x2 + x3, data = d)$coefficients[2]
}

analyze_block_94 <- function(d) {
  lm(y ~ x2 + x3, data = d)$coefficients[3]
}

# ---- main ----
d <- make_data()

# Run all analysis blocks
for (i in 1:94) {
  result <- get(paste0("analyze_block_", i))(d)
  cat("Block", i, "result:\n")
  print(result)
  cat("\n")
}

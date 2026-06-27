# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2 + 1.5*x1 - 0.8*x2 + 0.5*x3 + rnorm(n, 0, 0.5)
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
  mean(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_14 <- function(d) {
  hist(d$y)
}

analyze_block_15 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_16 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_17 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_18 <- function(d) {
  boxplot(y ~ x3, data = d)
}

analyze_block_19 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_20 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_21 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_22 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_23 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_24 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_25 <- function(d) {
  summary(lm(x1 ~ x2, data = d))
}

analyze_block_26 <- function(d) {
  summary(lm(x1 ~ x3, data = d))
}

analyze_block_27 <- function(d) {
  summary(lm(x2 ~ x3, data = d))
}

analyze_block_28 <- function(d) {
  mean(d$y[d$x3 == 1]) - mean(d$y[d$x3 == 0])
}

analyze_block_29 <- function(d) {
  sd(d$y[d$x3 == 1]) - sd(d$y[d$x3 == 0])
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 * x3, data = d))
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x2 * x3, data = d))
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2 + x1*x2, data = d))
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x3 + x1*x3, data = d))
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x2 + x3 + x2*x3, data = d))
}

analyze_block_36 <- function(d) {
  nrow(d[d$x1 > 0,])
}

analyze_block_37 <- function(d) {
  nrow(d[d$x2 > 0.5,])
}

analyze_block_38 <- function(d) {
  nrow(d[d$x3 == 1,])
}

analyze_block_39 <- function(d) {
  mean(d$y[d$x1 > 0])
}

analyze_block_40 <- function(d) {
  mean(d$y[d$x2 > 0.5])
}

analyze_block_41 <- function(d) {
  mean(d$y[d$x3 == 1])
}

analyze_block_42 <- function(d) {
  sd(d$y[d$x1 > 0])
}

analyze_block_43 <- function(d) {
  sd(d$y[d$x2 > 0.5])
}

analyze_block_44 <- function(d) {
  sd(d$y[d$x3 == 1])
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x1^2), data = d))
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x2^2), data = d))
}

analyze_block_47 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x3^2), data = d))
}

analyze_block_48 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x1*x2), data = d))
}

analyze_block_49 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x1*x3), data = d))
}

analyze_block_50 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x2*x3), data = d))
}

analyze_block_51 <- function(d) {
  aggregate(y ~ x3, data = d, FUN = mean)
}

analyze_block_52 <- function(d) {
  aggregate(y ~ x3, data = d, FUN = sd)
}

analyze_block_53 <- function(d) {
  aggregate(y ~ x1, data = d, FUN = mean)
}

analyze_block_54 <- function(d) {
  aggregate(y ~ x1, data = d, FUN = sd)
}

analyze_block_55 <- function(d) {
  aggregate(y ~ x2, data = d, FUN = mean)
}

analyze_block_56 <- function(d) {
  aggregate(y ~ x2, data = d, FUN = sd)
}

analyze_block_57 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_58 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_59 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_60 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_61 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_62 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_63 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_64 <- function(d) {
  hist(d$y)
}

analyze_block_65 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_66 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_67 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_68 <- function(d) {
  boxplot(y ~ x3, data = d)
}

analyze_block_69 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_70 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_71 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_72 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_73 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_74 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_75 <- function(d) {
  summary(lm(x1 ~ x2, data = d))
}

analyze_block_76 <- function(d) {
  summary(lm(x1 ~ x3, data = d))
}

analyze_block_77 <- function(d) {
  summary(lm(x2 ~ x3, data = d))
}

analyze_block_78 <- function(d) {
  mean(d$y[d$x3 == 1]) - mean(d$y[d$x3 == 0])
}

analyze_block_79 <- function(d) {
  sd(d$y[d$x3 == 1]) - sd(d$y[d$x3 == 0])
}

analyze_block_80 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_81 <- function(d) {
  summary(lm(y ~ x1 * x3, data = d))
}

analyze_block_82 <- function(d) {
  summary(lm(y ~ x2 * x3, data = d))
}

analyze_block_83 <- function(d) {
  summary(lm(y ~ x1 + x2 + x1*x2, data = d))
}

analyze_block_84 <- function(d) {
  summary(lm(y ~ x1 + x3 + x1*x3, data = d))
}

analyze_block_85 <- function(d) {
  summary(lm(y ~ x2 + x3 + x2*x3, data = d))
}

analyze_block_86 <- function(d) {
  nrow(d[d$x1 > 1,])
}

analyze_block_87 <- function(d) {
  nrow(d[d$x2 > 0.5,])
}

analyze_block_88 <- function(d) {
  nrow(d[d$x3 == 1,])
}

analyze_block_89 <- function(d) {
  mean(d$y[d$x1 > 1])
}

analyze_block_90 <- function(d) {
  mean(d$y[d$x2 > 0.5])
}

analyze_block_91 <- function(d) {
  mean(d$y[d$x3 == 1])
}

analyze_block_92 <- function(d) {
  sd(d$y[d$x1 > 1])
}

analyze_block_93 <- function(d) {
  sd(d$y[d$x2 > 0.5])
}

analyze_block_94 <- function(d) {
  sd(d$y[d$x3 == 1])
}

analyze_block_95 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x1^2), data = d))
}

analyze_block_96 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x2^2), data = d))
}

analyze_block_97 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x3^2), data = d))
}

analyze_block_98 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x1*x2), data = d))
}

analyze_block_99 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x1*x3), data = d))
}

analyze_block_100 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x2*x3), data = d))
}

# ---- main ----
d <- make_data()

# Calculate the mean of x1, grouped by x3
aggregate(x1 ~ x3, data = d, FUN = mean)

# Calculate the mean of y, grouped by x3
aggregate(y ~ x3, data = d, FUN = mean)

# Run all analyses
for (i in 1:100) {
  analysis_function <- get(paste0("analyze_block_", i))
  result <- analysis_function(d)
  cat("Block", i, "\n")
  print(result)
  cat("\n")
}

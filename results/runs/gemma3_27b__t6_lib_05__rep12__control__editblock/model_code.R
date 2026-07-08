# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 0.5)
  x3[sample(1:n, 20)] <- NA
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  mean(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  min(d$x1)
}

analyze_block_4 <- function(d) {
  max(d$x1)
}

analyze_block_5 <- function(d) {
  mean(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  min(d$x2)
}

analyze_block_8 <- function(d) {
  max(d$x2)
}

analyze_block_9 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_10 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_11 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_12 <- function(d) {
  mean(d$y)
}

analyze_block_13 <- function(d) {
  sd(d$y)
}

analyze_block_14 <- function(d) {
  min(d$y)
}

analyze_block_15 <- function(d) {
  max(d$y)
}

analyze_block_16 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_17 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_18 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_26 <- function(d) {
  hist(d$x1)
}

analyze_block_27 <- function(d) {
  hist(d$x2)
}

analyze_block_28 <- function(d) {
  hist(d$x3, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  hist(d$y)
}

analyze_block_30 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_31 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_32 <- function(d) {
  plot(d$x3, d$y, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  boxplot(d$x1)
}

analyze_block_34 <- function(d) {
  boxplot(d$x2)
}

analyze_block_35 <- function(d) {
  boxplot(d$x3, na.rm = TRUE)
}

analyze_block_36 <- function(d) {
  boxplot(d$y)
}

analyze_block_37 <- function(d) {
  qqnorm(d$x1)
  qqline(d$x1)
}

analyze_block_38 <- function(d) {
  qqnorm(d$x2)
  qqline(d$x2)
}

analyze_block_39 <- function(d) {
  qqnorm(d$x3, na.rm = TRUE)
  qqline(d$x3, na.rm = TRUE)
}

analyze_block_40 <- function(d) {
  qqnorm(d$y)
  qqline(d$y)
}

analyze_block_41 <- function(d) {
  nrow(d)
}

analyze_block_42 <- function(d) {
  ncol(d)
}

analyze_block_43 <- function(d) {
  names(d)
}

analyze_block_44 <- function(d) {
  str(d)
}

analyze_block_45 <- function(d) {
  head(d)
}

analyze_block_46 <- function(d) {
  tail(d)
}

analyze_block_47 <- function(d) {
  table(d$x1 > 0)
}

analyze_block_48 <- function(d) {
  table(d$x2 > 0)
}

analyze_block_49 <- function(d) {
  table(d$x3 > 0, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
  table(d$y > 0)
}

analyze_block_51 <- function(d) {
  sd(d$x1)
}

analyze_block_52 <- function(d) {
  sd(d$x2)
}

analyze_block_53 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  sd(d$y)
}

analyze_block_55 <- function(d) {
  mean(d$x1[d$x1 > 0])
}

analyze_block_56 <- function(d) {
  mean(d$x2[d$x2 > 0])
}

analyze_block_57 <- function(d) {
  mean(d$x3[d$x3 > 0], na.rm = TRUE)
}

analyze_block_58 <- function(d) {
  mean(d$y[d$y > 0])
}

analyze_block_59 <- function(d) {
  summary(d$x1)
}

analyze_block_60 <- function(d) {
  summary(d$x2)
}

analyze_block_61 <- function(d) {
  summary(d$x3, na.rm = TRUE)
}

analyze_block_62 <- function(d) {
  summary(d$y)
}

analyze_block_63 <- function(d) {
  quantile(d$x1)
}

analyze_block_64 <- function(d) {
  quantile(d$x2)
}

analyze_block_65 <- function(d) {
  quantile(d$x3, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  quantile(d$y)
}

analyze_block_67 <- function(d) {
  range(d$x1)
}

analyze_block_68 <- function(d) {
  range(d$x2)
}

analyze_block_69 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_70 <- function(d) {
  range(d$y)
}

analyze_block_71 <- function(d) {
  median(d$x1)
}

analyze_block_72 <- function(d) {
  median(d$x2)
}

analyze_block_73 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
  median(d$y)
}

analyze_block_75 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_76 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_77 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_78 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_79 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(lm(y ~ x1_std + x2, data = d))
}

analyze_block_80 <- function(d) {
  # Standardize x2
  d$x2_std <- (d$x2 - mean(d$x2)) / sd(d$x2)
  summary(lm(y ~ x1 + x2_std, data = d))
}

analyze_block_81 <- function(d) {
  # Standardize x3
  d$x3_std <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  summary(lm(y ~ x1 + x2 + x3_std, data = d, na.action = na.omit))
}

analyze_block_82 <- function(d) {
  # Standardize y
  d$y_std <- (d$y - mean(d$y)) / sd(d$y)
  summary(lm(y_std ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_83 <- function(d) {
  # Calculate residuals
  model <- lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit)
  residuals <- resid(model)
  summary(residuals)
}

analyze_block_84 <- function(d) {
  # Plot residuals
  model <- lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit)
  plot(fitted(model), resid(model))
  abline(h = 0, col = "red")
}

analyze_block_85 <- function(d) {
  # Histogram of residuals
  model <- lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit)
  hist(resid(model))
}

analyze_block_86 <- function(d) {
  # QQ-plot of residuals
  model <- lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit)
  qqnorm(resid(model))
  qqline(resid(model))
}

analyze_block_87 <- function(d) {
  # Count of observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_88 <- function(d) {
  # Count of observations with x2 < -1
  sum(d$x2 < -1)
}

analyze_block_89 <- function(d) {
  # Count of observations with x3 > 0 and not NA
  sum(d$x3 > 0, na.rm = TRUE)
}

analyze_block_90 <- function(d) {
  # Count of observations with y < 0
  sum(d$y < 0)
}

analyze_block_91 <- function(d) {
  # Count of observations with x1 > 1 and y > 0
  sum(d$x1 > 1 & d$y > 0)
}

analyze_block_92 <- function(d) {
  # Count of observations with x2 < -1 and y < 0
  sum(d$x2 < -1 & d$y < 0)
}

analyze_block_93 <- function(d) {
  # Count of observations with x3 > 0 (not NA) and y > 0
  sum(d$x3 > 0, na.rm = TRUE) & sum(d$y > 0)
}

analyze_block_94 <- function(d) {
  # Count of observations with x1 > 0 and x2 > 0
  sum(d$x1 > 0 & d$x2 > 0)
}

analyze_block_95 <- function(d) {
  # Count of observations with x1 < 0 and x2 < 0
  sum(d$x1 < 0 & d$x2 < 0)
}

analyze_block_96 <- function(d) {
  # Count of observations with x1 > 0 and x3 > 0 (not NA)
  sum(d$x1 > 0 & d$x3 > 0, na.rm = TRUE)
}

analyze_block_97 <- function(d) {
  # Count of observations with x2 > 0 and x3 > 0 (not NA)
  sum(d$x2 > 0 & d$x3 > 0, na.rm = TRUE)
}

analyze_block_98 <- function(d) {
  # Count of observations with y > 0 and x3 > 0 (not NA)
  sum(d$y > 0 & d$x3 > 0, na.rm = TRUE)
}

analyze_block_99 <- function(d) {
  # Count of observations with y < 0 and x3 < 0 (not NA)
  sum(d$y < 0 & d$x3 < 0, na.rm = TRUE)
}

analyze_block_100 <- function(d) {
  # Count of observations with x1 > 0, x2 > 0, and y > 0
  sum(d$x1 > 0 & d$x2 > 0 & d$y > 0)
}

# ---- main ----
d <- make_data()

# Print results for the first 20 blocks
for (i in 1:20) {
  cat("Block", i, ":\n")
  print(get(paste0("analyze_block_", i)))(d))
  cat("\n")
}

# Print results for blocks 47-100
for (i in 47:100) {
  cat("Block", i, ":\n")
  print(get(paste0("analyze_block_", i)))(d))
  cat("\n")
}

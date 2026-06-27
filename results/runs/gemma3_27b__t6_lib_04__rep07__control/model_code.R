# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  mean(d$y)
}

analyze_block_6 <- function(d) {
  median(d$y)
}

analyze_block_7 <- function(d) {
  summary(d$x2)
}

analyze_block_8 <- function(d) {
  sd(d$x2)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  mean(d$x3)
}

analyze_block_11 <- function(d) {
  sd(d$x3)
}

analyze_block_12 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)
}

analyze_block_19 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_20 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_21 <- function(d) {
  tapply(d$y, d$g, median)
}

analyze_block_22 <- function(d) {
  tapply(d$x1, d$g, mean)
}

analyze_block_23 <- function(d) {
  tapply(d$x2, d$g, mean)
}

analyze_block_24 <- function(d) {
  tapply(d$x3, d$g, mean)
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x1, data = d)
  anova(model)
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x2, data = d)
  anova(model)
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x3, data = d)
  anova(model)
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  anova(model)
}

analyze_block_29 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  anova(model)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  anova(model)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 * g, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x2 * g, data = d)
  summary(model)
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x3 * g, data = d)
  summary(model)
}

analyze_block_35 <- function(d) {
  model <- lm(y ~ x1 + x2 * g, data = d)
  summary(model)
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x3 * g, data = d)
  summary(model)
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x2 + x3 * g, data = d)
  summary(model)
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 * g, data = d)
  summary(model)
}

analyze_block_39 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_40 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_41 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_42 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_43 <- function(d) {
  pairs(d[, c("x1", "x2", "x3", "y")])
}

analyze_block_44 <- function(d) {
  hist(d$y)
}

analyze_block_45 <- function(d) {
  hist(d$x1)
}

analyze_block_46 <- function(d) {
  hist(d$x2)
}

analyze_block_47 <- function(d) {
  hist(d$x3)
}

analyze_block_48 <- function(d) {
  qqnorm(d$y)
  qqline(d$y)
}

analyze_block_49 <- function(d) {
  qqnorm(d$x1)
  qqline(d$x1)
}

analyze_block_50 <- function(d) {
  qqnorm(d$x2)
  qqline(d$x2)
}

analyze_block_51 <- function(d) {
  qqnorm(d$x3)
  qqline(d$x3)
}

analyze_block_52 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_53 <- function(d) {
  d$x2_std <- (d$x2 - mean(d$x2)) / sd(d$x2)
  summary(d$x2_std)
}

analyze_block_54 <- function(d) {
  d$x3_std <- (d$x3 - mean(d$x3)) / sd(d$x3)
  summary(d$x3_std)
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1_std, data = d)
  summary(model)
}

analyze_block_56 <- function(d) {
  model <- lm(y ~ x2_std, data = d)
  summary(model)
}

analyze_block_57 <- function(d) {
  model <- lm(y ~ x3_std, data = d)
  summary(model)
}

analyze_block_58 <- function(d) {
  model <- lm(y ~ x1_std + x2_std, data = d)
  summary(model)
}

analyze_block_59 <- function(d) {
  model <- lm(y ~ x1_std + x3_std, data = d)
  summary(model)
}

analyze_block_60 <- function(d) {
  model <- lm(y ~ x2_std + x3_std, data = d)
  summary(model)
}

analyze_block_61 <- function(d) {
  model <- lm(y ~ x1_std + x2_std + x3_std, data = d)
  summary(model)
}

analyze_block_62 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_63 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mean(d$x1_std)
}

analyze_block_64 <- function(d) {
  sum(d$y > 0)
}

analyze_block_65 <- function(d) {
  sum(d$x1 > 0)
}

analyze_block_66 <- function(d) {
  model <- lm(y ~ x1, data = d)
  predict(model, newdata = data.frame(x1 = 2))
}

analyze_block_67 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_68 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 0, x2 = 0, x3 = 0))
}

analyze_block_69 <- function(d) {
  # Count observations where x1 is greater than 1
  sum(d$x1 > 1)
}

analyze_block_70 <- function(d) {
  # Count observations where y is less than -1
  sum(d$y < -1)
}

analyze_block_71 <- function(d) {
  # Calculate the mean of x2 for observations where g is "A"
  mean(d$x2[d$g == "A"])
}

analyze_block_72 <- function(d) {
  # Calculate the median of y for observations where g is "B"
  median(d$y[d$g == "B"])
}

analyze_block_73 <- function(d) {
  # Calculate the correlation between x1 and y for observations where g is "C"
  cor(d$x1[d$g == "C"], d$y[d$g == "C"])
}

analyze_block_74 <- function(d) {
  # Calculate the mean of x1 for observations where x2 is positive
  mean(d$x1[d$x2 > 0])
}

analyze_block_75 <- function(d) {
  # Calculate the median of y for observations where x3 is negative
  median(d$y[d$x3 < 0])
}

analyze_block_76 <- function(d) {
  # Count observations where x1 is greater than 0 and y is positive
  sum(d$x1 > 0 & d$y > 0)
}

analyze_block_77 <- function(d) {
  # Calculate the mean of y for observations where x1 is greater than 1 and x2 is less than -1
  mean(d$y[d$x1 > 1 & d$x2 < -1])
}

analyze_block_78 <- function(d) {
  # Calculate the standard deviation of x3 for observations where g is "A"
  sd(d$x3[d$g == "A"])
}

analyze_block_79 <- function(d) {
  # Calculate the variance of y for observations where g is "B"
  var(d$y[d$g == "B"])
}

analyze_block_80 <- function(d) {
  # Calculate the range of x1 for observations where g is "C"
  range(d$x1[d$g == "C"])
}

analyze_block_81 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Count observations where standardized x1 is greater than 1
  sum(d$x1_std > 1)
}

analyze_block_82 <- function(d) {
  # Count observations where y is greater than 0 and x1 is less than 0
  sum(d$y > 0 & d$x1 < 0)
}

analyze_block_83 <- function(d) {
  # Calculate the mean of x2 for observations where g is "A" and x1 is positive
  mean(d$x2[d$g == "A" & d$x1 > 0])
}

analyze_block_84 <- function(d) {
  # Calculate the median of y for observations where g is "B" and x3 is negative
  median(d$y[d$g == "B" & d$x3 < 0])
}

analyze_block_85 <- function(d) {
  # Calculate the correlation between x1 and y for observations where g is "C" and x2 is positive
  cor(d$x1[d$g == "C" & d$x2 > 0], d$y[d$g == "C" & d$x2 > 0])
}

analyze_block_86 <- function(d) {
  # Count observations where x1 is greater than 1 and y is less than -1
  sum(d$x1 > 1 & d$y < -1)
}

analyze_block_87 <- function(d) {
  # Calculate the mean of y for observations where x1 is greater than 0 and x2 is less than 0
  mean(d$y[d$x1 > 0 & d$x2 < 0])
}

analyze_block_88 <- function(d) {
  # Calculate the median of x3 for observations where g is "A" and y is positive
  median(d$x3[d$g == "A" & d$y > 0])
}

analyze_block_89 <- function(d) {
  # Calculate the standard deviation of x2 for observations where g is "B" and x1 is negative
  sd(d$x2[d$g == "B" & d$x1 < 0])
}

analyze_block_90 <- function(d) {
  # Calculate the variance of y for observations where g is "C" and x3 is positive
  var(d$y[d$g == "C" & d$x3 > 0])
}

analyze_block_91 <- function(d) {
  # Count observations where x1 is greater than 1 and x2 is less than -1 and y is positive
  sum(d$x1 > 1 & d$x2 < -1 & d$y > 0)
}

analyze_block_92 <- function(d) {
  # Calculate the mean of y for observations where x1 is greater than 0, x2 is less than 0, and x3 is positive
  mean(d$y[d$x1 > 0 & d$x2 < 0 & d$x3 > 0])
}

analyze_block_93 <- function(d) {
  # Calculate the median of x3 for observations where g is "A", x1 is positive, and y is negative
  median(d$x3[d$g == "A" & d$x1 > 0 & d$y < 0])
}

analyze_block_94 <- function(d) {
  # Calculate the standard deviation of x2 for observations where g is "B", x1 is negative, and y is positive
  sd(d$x2[d$g == "B" & d$x1 < 0 & d$y > 0])
}

analyze_block_95 <- function(d) {
  # Calculate the variance of y for observations where g is "C", x1 is positive, and x3 is negative
  var(d$y[d$g == "C" & d$x1 > 0 & d$x3 < 0])
}

analyze_block_96 <- function(d) {
  # Count observations where x1 is greater than 2 and y is less than -2
  sum(d$x1 > 2 & d$y < -2)
}

analyze_block_97 <- function(d) {
  # Calculate the mean of y for observations where x1 is greater than 1 and x2 is greater than 1
  mean(d$y[d$x1 > 1 & d$x2 > 1])
}

analyze_block_98 <- function(d) {
  # Calculate the median of x3 for observations where g is "A" and y is greater than 0
  median(d$x3[d$g == "A" & d$y > 0])
}

analyze_block_99 <- function(d) {
  # Calculate the standard deviation of x2 for observations where g is "B" and x1 is greater than 0
  sd(d$x2[d$g == "B" & d$x1 > 0])
}

analyze_block_100 <- function(d) {
  # Calculate the variance of y for observations where g is "C" and x3 is less than 0
  var(d$y[d$g == "C" & d$x3 < 0])
}

# Example usage:
# Assuming you have a dataframe named 'data'
# result <- analyze_block_1(data)
# print(result)

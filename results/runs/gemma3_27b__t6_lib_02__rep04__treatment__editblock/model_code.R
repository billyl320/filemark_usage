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
  hist(d$x1)
}

analyze_block_28 <- function(d) {
  hist(d$x2)
}

analyze_block_29 <- function(d) {
  hist(d$x3)
}

analyze_block_30 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_31 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_32 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_33 <- function(d) {
  boxplot(d$y ~ d$x1)
}

analyze_block_34 <- function(d) {
  boxplot(d$y ~ d$x2)
}

analyze_block_35 <- function(d) {
  boxplot(d$y ~ d$x3)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$r.squared
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$r.squared
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$r.squared
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$r.squared
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  summary(m)$r.squared
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  summary(m)$r.squared
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  summary(m)$r.squared
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  gm
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  gm
}

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  gm
}

analyze_block_50 <- function(d) {
  quantile(d$y)
}

analyze_block_51 <- function(d) {
  quantile(d$x1)
}

analyze_block_52 <- function(d) {
  quantile(d$x2)
}

analyze_block_53 <- function(d) {
  quantile(d$x3)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1, data = d)
  confint(m)
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x2, data = d)
  confint(m)
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x3, data = d)
  confint(m)
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  confint(m)
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  confint(m)
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  confint(m)
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  confint(m)
}

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  confint(m)
}

analyze_block_63 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  confint(m)
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  confint(m)
}

analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x3 + x1*x3, data = d)
  confint(m)
}

analyze_block_66 <- function(d) {
  m <- lm(y ~ x2 + x3 + x2*x3, data = d)
  confint(m)
}

analyze_block_67 <- function(d) {
  summary(d$x1)
}

analyze_block_68 <- function(d) {
  summary(d$x2)
}

analyze_block_69 <- function(d) {
  summary(d$x3)
}

analyze_block_70 <- function(d) {
  m <- lm(y ~ x1, data = d)
  predict(m, newdata = data.frame(x1 = 0))
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x2, data = d)
  predict(m, newdata = data.frame(x2 = 0))
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x3, data = d)
  predict(m, newdata = data.frame(x3 = 0))
}

analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0))
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  predict(m, newdata = data.frame(x1 = 0, x3 = 0))
}

analyze_block_75 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  predict(m, newdata = data.frame(x2 = 0, x3 = 0))
}

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0, x3 = 0))
}

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0))
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  predict(m, newdata = data.frame(x1 = 0, x3 = 0))
}

analyze_block_79 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  predict(m, newdata = data.frame(x2 = 0, x3 = 0))
}

analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0))
}

analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x3 + x1*x3, data = d)
  predict(m, newdata = data.frame(x1 = 0, x3 = 0))
}

analyze_block_82 <- function(d) {
  m <- lm(y ~ x2 + x3 + x2*x3, data = d)
  predict(m, newdata = data.frame(x2 = 0, x3 = 0))
}

analyze_block_83 <- function(d) {
  nrow(d)
}

analyze_block_84 <- function(d) {
  ncol(d)
}

analyze_block_85 <- function(d) {
  names(d)
}

analyze_block_86 <- function(d) {
  m <- lm(y ~ x1, data = d)
  anova(m)
}

analyze_block_87 <- function(d) {
  m <- lm(y ~ x2, data = d)
  anova(m)
}

analyze_block_88 <- function(d) {
  m <- lm(y ~ x3, data = d)
  anova(m)
}

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  anova(m)
}

analyze_block_91 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  anova(m)
}

analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_93 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  anova(m)
}

analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  anova(m)
}

analyze_block_95 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  anova(m)
}

analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  anova(m)
}

analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x3 + x1*x3, data = d)
  anova(m)
}

analyze_block_98 <- function(d) {
  m <- lm(y ~ x2 + x3 + x2*x3, data = d)
  anova(m)
}

analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$adj.r.squared
}

analyze_block_100 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$adj.r.squared
}

# Example usage:
data <- data.frame(x1 = rnorm(100), x2 = rnorm(100), x3 = rnorm(100), y = rnorm(100))
result <- analyze_block_100(data)
print(result)

# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rpois(n, lambda = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y, g = g)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$x2)
}

analyze_block_3 <- function(d) {
  sd(d$y)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  t.test(d$y ~ d$g)
}

analyze_block_6 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_7 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_8 <- function(d) {
  coef(lm(y ~ x1 + x2, data = d))
}

analyze_block_9 <- function(d) {
  confint(lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
  anova(lm(y ~ x1 + x2, data = d))
}

analyze_block_11 <- function(d) {
  summary(glm(y ~ x1 + x2, family = gaussian(), data = d))
}

analyze_block_12 <- function(d) {
  predict(glm(y ~ x1 + x2, family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_13 <- function(d) {
  coef(glm(y ~ x1 + x2, family = gaussian(), data = d))
}

analyze_block_14 <- function(d) {
  confint(glm(y ~ x1 + x2, family = gaussian(), data = d))
}

analyze_block_15 <- function(d) {
  anova(glm(y ~ x1 + x2, family = gaussian(), data = d))
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_17 <- function(d) {
  predict(lm(y ~ x1 * x2, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_18 <- function(d) {
  coef(lm(y ~ x1 * x2, data = d))
}

analyze_block_19 <- function(d) {
  confint(lm(y ~ x1 * x2, data = d))
}

analyze_block_20 <- function(d) {
  anova(lm(y ~ x1 * x2, data = d))
}

analyze_block_21 <- function(d) {
  summary(glm(y ~ x1 * x2, family = gaussian(), data = d))
}

analyze_block_22 <- function(d) {
  predict(glm(y ~ x1 * x2, family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_23 <- function(d) {
  coef(glm(y ~ x1 * x2, family = gaussian(), data = d))
}

analyze_block_24 <- function(d) {
  confint(glm(y ~ x1 * x2, family = gaussian(), data = d))
}

analyze_block_25 <- function(d) {
  anova(glm(y ~ x1 * x2, family = gaussian(), data = d))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_27 <- function(d) {
  predict(lm(y ~ x1 + x2 + g, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5), g = c("a", "b")))
}

analyze_block_28 <- function(d) {
  coef(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_29 <- function(d) {
  confint(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_30 <- function(d) {
  anova(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_31 <- function(d) {
  summary(glm(y ~ x1 + x2 + g, family = gaussian(), data = d))
}

analyze_block_32 <- function(d) {
  predict(glm(y ~ x1 + x2 + g, family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5), g = c("a", "b")))
}

analyze_block_33 <- function(d) {
  coef(glm(y ~ x1 + x2 + g, family = gaussian(), data = d))
}

analyze_block_34 <- function(d) {
  confint(glm(y ~ x1 + x2 + g, family = gaussian(), data = d))
}

analyze_block_35 <- function(d) {
  anova(glm(y ~ x1 + x2 + g, family = gaussian(), data = d))
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 * x2 * g, data = d))
}

analyze_block_37 <- function(d) {
  predict(lm(y ~ x1 * x2 * g, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5), g = c("a", "b")))
}

analyze_block_38 <- function(d) {
  coef(lm(y ~ x1 * x2 * g, data = d))
}

analyze_block_39 <- function(d) {
  confint(lm(y ~ x1 * x2 * g, data = d))
}

analyze_block_40 <- function(d) {
  anova(lm(y ~ x1 * x2 * g, data = d))
}

analyze_block_41 <- function(d) {
  summary(glm(y ~ x1 * x2 * g, family = gaussian(), data = d))
}

analyze_block_42 <- function(d) {
  predict(glm(y ~ x1 * x2 * g, family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5), g = c("a", "b")))
}

analyze_block_43 <- function(d) {
  coef(glm(y ~ x1 * x2 * g, family = gaussian(), data = d))
}

analyze_block_44 <- function(d) {
  confint(glm(y ~ x1 * x2 * g, family = gaussian(), data = d))
}

analyze_block_45 <- function(d) {
  anova(glm(y ~ x1 * x2 * g, family = gaussian(), data = d))
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + x2, data = d))
}

analyze_block_47 <- function(d) {
  predict(lm(y ~ poly(x1, 2) + x2, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_48 <- function(d) {
  coef(lm(y ~ poly(x1, 2) + x2, data = d))
}

analyze_block_49 <- function(d) {
  confint(lm(y ~ poly(x1, 2) + x2, data = d))
}

analyze_block_50 <- function(d) {
  anova(lm(y ~ poly(x1, 2) + x2, data = d))
}

analyze_block_51 <- function(d) {
  summary(glm(y ~ poly(x1, 2) + x2, family = gaussian(), data = d))
}

analyze_block_52 <- function(d) {
  predict(glm(y ~ poly(x1, 2) + x2, family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_53 <- function(d) {
  coef(glm(y ~ poly(x1, 2) + x2, family = gaussian(), data = d))
}

analyze_block_54 <- function(d) {
  confint(glm(y ~ poly(x1, 2) + x2, family = gaussian(), data = d))
}

analyze_block_55 <- function(d) {
  anova(glm(y ~ poly(x1, 2) + x2, family = gaussian(), data = d))
}

analyze_block_56 <- function(d) {
  summary(lm(y ~ poly(x1, 3) + x2, data = d))
}

analyze_block_57 <- function(d) {
  predict(lm(y ~ poly(x1, 3) + x2, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_58 <- function(d) {
  coef(lm(y ~ poly(x1, 3) + x2, data = d))
}

analyze_block_59 <- function(d) {
  confint(lm(y ~ poly(x1, 3) + x2, data = d))
}

analyze_block_60 <- function(d) {
  nrow(d[d$x1 > 1, ])
}

analyze_block_61 <- function(d) {
  summary(lm(y ~ I(x1^2) + x2, data = d))
}

analyze_block_62 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
  predict(lm(y ~ I(x1^2) + x2, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_64 <- function(d) {
  coef(lm(y ~ I(x1^2) + x2, data = d))
}

analyze_block_65 <- function(d) {
  confint(lm(y ~ I(x1^2) + x2, data = d))
}

analyze_block_66 <- function(d) {
  anova(lm(y ~ I(x1^2) + x2, data = d))
}

analyze_block_67 <- function(d) {
  summary(glm(y ~ I(x1^2) + x2, family = gaussian(), data = d))
}

analyze_block_68 <- function(d) {
  predict(glm(y ~ I(x1^2) + x2, family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_69 <- function(d) {
  coef(glm(y ~ I(x1^2) + x2, family = gaussian(), data = d))
}

analyze_block_70 <- function(d) {
  nrow(d[d$x1 > 1, ])
}

analyze_block_71 <- function(d) {
  confint(glm(y ~ I(x1^2) + x2, family = gaussian(), data = d))
}

analyze_block_72 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
  anova(glm(y ~ I(x1^2) + x2, family = gaussian(), data = d))
}

analyze_block_74 <- function(d) {
  summary(lm(y ~ x1 + x2 + g + I(x1^2), data = d))
}

analyze_block_75 <- function(d) {
  predict(lm(y ~ x1 + x2 + g + I(x1^2), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5), g = c("a", "b")))
}

analyze_block_76 <- function(d) {
  coef(lm(y ~ x1 + x2 + g + I(x1^2), data = d))
}

analyze_block_77 <- function(d) {
  confint(lm(y ~ x1 + x2 + g + I(x1^2), data = d))
}

analyze_block_78 <- function(d) {
  anova(lm(y ~ x1 + x2 + g + I(x1^2), data = d))
}

analyze_block_79 <- function(d) {
  summary(glm(y ~ x1 + x2 + g + I(x1^2), family = gaussian(), data = d))
}

analyze_block_80 <- function(d) {
  nrow(d[d$x1 > 1, ])
}

analyze_block_81 <- function(d) {
  predict(glm(y ~ x1 + x2 + g + I(x1^2), family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5), g = c("a", "b")))
}

analyze_block_82 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_83 <- function(d) {
  coef(glm(y ~ x1 + x2 + g + I(x1^2), family = gaussian(), data = d))
}

analyze_block_84 <- function(d) {
  confint(glm(y ~ x1 + x2 + g + I(x1^2), family = gaussian(), data = d))
}

analyze_block_85 <- function(d) {
  anova(glm(y ~ x1 + x2 + g + I(x1^2), family = gaussian(), data = d))
}

analyze_block_86 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_87 <- function(d) {
  predict(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_88 <- function(d) {
  coef(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_89 <- function(d) {
  confint(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_90 <- function(d) {
  anova(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_91 <- function(d) {
  summary(glm(y ~ x1 + x2 + I(x1^2) + I(x2^2), family = gaussian(), data = d))
}

analyze_block_92 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_93 <- function(d) {
  predict(glm(y ~ x1 + x2 + I(x1^2) + I(x2^2), family = gaussian(), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5)))
}

analyze_block_94 <- function(d) {
  coef(glm(y ~ x1 + x2 + I(x1^2) + I(x2^2), family = gaussian(), data = d))
}

analyze_block_95 <- function(d) {
  confint(glm(y ~ x1 + x2 + I(x1^2) + I(x2^2), family = gaussian(), data = d))
}

analyze_block_96 <- function(d) {
  anova(glm(y ~ x1 + x2 + I(x1^2) + I(x2^2), family = gaussian(), data = d))
}

analyze_block_97 <- function(d) {
  summary(lm(y ~ x1 + x2 + g + I(x1^2) + I(x2^2), data = d))
}

analyze_block_98 <- function(d) {
  predict(lm(y ~ x1 + x2 + g + I(x1^2) + I(x2^2), data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0.5, 0.5), g = c("a", "b")))
}

analyze_block_99 <- function(d) {
  coef(lm(y ~ x1 + x2 + g + I(x1^2) + I(x2^2), data = d))
}

analyze_block_100 <- function(d) {
  confint(lm(y ~ x1 + x2 + g + I(x1^2) + I(x2^2), data = d))
}

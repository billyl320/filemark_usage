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
  summary(d)
}

analyze_block_2 <- function(d) {
  m <- lm(d$y ~ d$x1, data = d)            # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$y, main = "Histogram of y")
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of x1 vs y")
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2, data = d)
  summary(m)
}

analyze_block_7 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3, data = d)
  summary(m)
}

analyze_block_9 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3, data = d)
  summary(m)
}

analyze_block_10 <- function(d) {
  plot(d$x1, d$x2, main = "Scatterplot of x1 vs x2")
}

analyze_block_11 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_12 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_13 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_14 <- function(d) {
  boxplot(d$y ~ d$x1, main = "Boxplot of y vs x1")
}

analyze_block_15 <- function(d) {
  boxplot(d$y ~ d$x2, main = "Boxplot of y vs x2")
}

analyze_block_16 <- function(d) {
  boxplot(d$y ~ d$x3, main = "Boxplot of y vs x3")
}

analyze_block_17 <- function(d) {
  m <- lm(d$y ~ d$x1)
  confint(m)
}

analyze_block_18 <- function(d) {
  m <- lm(d$y ~ d$x2)
  confint(m)
}

analyze_block_19 <- function(d) {
  m <- lm(d$y ~ d$x3)
  confint(m)
}

analyze_block_20 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  confint(m)
}

analyze_block_21 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  confint(m)
}

analyze_block_22 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  confint(m)
}

analyze_block_23 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  confint(m)
}

analyze_block_24 <- function(d) {
  plot(predict(lm(d$y ~ d$x1)), d$y, main = "Predicted vs Actual (x1)")
}

analyze_block_25 <- function(d) {
  plot(predict(lm(d$y ~ d$x2)), d$y, main = "Predicted vs Actual (x2)")
}

analyze_block_26 <- function(d) {
  plot(predict(lm(d$y ~ d$x3)), d$y, main = "Predicted vs Actual (x3)")
}

analyze_block_27 <- function(d) {
  plot(predict(lm(d$y ~ d$x1 + d$x2)), d$y, main = "Predicted vs Actual (x1+x2)")
}

analyze_block_28 <- function(d) {
  plot(predict(lm(d$y ~ d$x1 + d$x3)), d$y, main = "Predicted vs Actual (x1+x3)")
}

analyze_block_29 <- function(d) {
  plot(predict(lm(d$y ~ d$x2 + d$x3)), d$y, main = "Predicted vs Actual (x2+x3)")
}

analyze_block_30 <- function(d) {
  plot(predict(lm(d$y ~ d$x1 + d$x2 + d$x3)), d$y, main = "Predicted vs Actual (x1+x2+x3)")
}

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  hist(z, main = "Histogram of Standardized x1")
}

analyze_block_32 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  hist(z, main = "Histogram of Standardized x2")
}

analyze_block_33 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  hist(z, main = "Histogram of Standardized x3")
}

analyze_block_34 <- function(d) {
  m <- lm(d$y ~ d$x1)
  summary(m)$r.squared
}

analyze_block_35 <- function(d) {
  m <- lm(d$y ~ d$x2)
  summary(m)$r.squared
}

analyze_block_36 <- function(d) {
  m <- lm(d$y ~ d$x3)
  summary(m)$r.squared
}

analyze_block_37 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  summary(m)$r.squared
}

analyze_block_38 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  summary(m)$r.squared
}

analyze_block_39 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  summary(m)$r.squared
}

analyze_block_40 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  summary(m)$r.squared
}

analyze_block_41 <- function(d) {
  m <- lm(d$y ~ d$x1)
  anova(m)
}

analyze_block_42 <- function(d) {
  m <- lm(d$y ~ d$x2)
  anova(m)
}

analyze_block_43 <- function(d) {
  m <- lm(d$y ~ d$x3)
  anova(m)
}

analyze_block_44 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  anova(m)
}

analyze_block_45 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  anova(m)
}

analyze_block_46 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  anova(m)
}

analyze_block_47 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  anova(m)
}

analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ z)
  summary(m)$coefficients
}

analyze_block_49 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  m <- lm(d$y ~ z)
  summary(m)$coefficients
}

analyze_block_50 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  m <- lm(d$y ~ z)
  summary(m)$coefficients
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- run analyses ----
results <- list()
results[[1]] <- analyze_block_1(d)
results[[2]] <- analyze_block_2(d)
results[[3]] <- analyze_block_3(d)
results[[4]] <- analyze_block_4(d)
results[[5]] <- analyze_block_5(d)
results[[6]] <- analyze_block_6(d)
results[[7]] <- analyze_block_7(d)
results[[8]] <- analyze_block_8(d)
results[[9]] <- analyze_block_9(d)
results[[10]] <- analyze_block_10(d)
results[[11]] <- analyze_block_11(d)
results[[12]] <- analyze_block_12(d)
results[[13]] <- analyze_block_13(d)
results[[14]] <- analyze_block_14(d)
results[[15]] <- analyze_block_15(d)
results[[16]] <- analyze_block_16(d)
results[[17]] <- analyze_block_17(d)
results[[18]] <- analyze_block_18(d)
results[[19]] <- analyze_block_19(d)
results[[20]] <- analyze_block_20(d)
results[[21]] <- analyze_block_21(d)
results[[22]] <- analyze_block_22(d)
results[[23]] <- analyze_block_23(d)
results[[24]] <- analyze_block_24(d)
results[[25]] <- analyze_block_25(d)
results[[26]] <- analyze_block_26(d)
results[[27]] <- analyze_block_27(d)
results[[28]] <- analyze_block_28(d)
results[[29]] <- analyze_block_29(d)
results[[30]] <- analyze_block_30(d)
results[[31]] <- analyze_block_31(d)
results[[32]] <- analyze_block_32(d)
results[[33]] <- analyze_block_33(d)
results[[34]] <- analyze_block_34(d)
results[[35]] <- analyze_block_35(d)
results[[36]] <- analyze_block_36(d)
results[[37]] <- analyze_block_37(d)
results[[38]] <- analyze_block_38(d)
results[[39]] <- analyze_block_39(d)
results[[40]] <- analyze_block_40(d)
results[[41]] <- analyze_block_41(d)
results[[42]] <- analyze_block_42(d)
results[[43]] <- analyze_block_43(d)
results[[44]] <- analyze_block_44(d)
results[[45]] <- analyze_block_45(d)
results[[46]] <- analyze_block_46(d)
results[[47]] <- analyze_block_47(d)
results[[48]] <- analyze_block_48(d)
results[[49]] <- analyze_block_49(d)
results[[50]] <- analyze_block_50(d)

# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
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
  table(d$g)
}

analyze_block_7 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_8 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(m)$coefficients
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  anova(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1, data = d)            # [block 20]
  summary(m)$coefficients
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(m)$coefficients
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  anova(m)
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x2 > 1)
}

analyze_block_31 <- function(d) {
  cnt <- sum(d$x3 > 1)
}

analyze_block_32 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 47]
}

analyze_block_33 <- function(d) {
  sd(d$x1)
}

analyze_block_34 <- function(d) {
  sd(d$x2)
}

analyze_block_35 <- function(d) {
  sd(d$x3)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients
}

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 39]
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x2 > 1)
}

analyze_block_41 <- function(d) {
  cnt <- sum(d$x3 > 1)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(m)$coefficients
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  anova(m)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(m)$coefficients
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + g, data = d)
  anova(m)
}

analyze_block_59 <- function(d) {
  mu <- mean(d$x1)
  sd <- sd(d$x1)
  c((mu - 1) / sd, (mu + 1) / sd)
}

analyze_block_60 <- function(d) {
  mu <- mean(d$x2)
  sd <- sd(d$x2)
  c((mu - 1) / sd, (mu + 1) / sd)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- analysis ----
results <- list()
results$block_1 <- analyze_block_1(d)
results$block_2 <- analyze_block_2(d)
results$block_3 <- analyze_block_3(d)
results$block_4 <- analyze_block_4(d)
results$block_5 <- analyze_block_5(d)
results$block_6 <- analyze_block_6(d)
results$block_7 <- analyze_block_7(d)
results$block_8 <- analyze_block_8(d)
results$block_9 <- analyze_block_9(d)
results$block_10 <- analyze_block_10(d)
results$block_11 <- analyze_block_11(d)
results$block_12 <- analyze_block_12(d)
results$block_13 <- analyze_block_13(d)
results$block_14 <- analyze_block_14(d)
results$block_15 <- analyze_block_15(d)
results$block_16 <- analyze_block_16(d)
results$block_17 <- analyze_block_17(d)
results$block_18 <- analyze_block_18(d)
results$block_19 <- analyze_block_19(d)
results$block_20 <- analyze_block_20(d)
results$block_21 <- analyze_block_21(d)
results$block_22 <- analyze_block_22(d)
results$block_23 <- analyze_block_23(d)
results$block_24 <- analyze_block_24(d)
results$block_25 <- analyze_block_25(d)
results$block_26 <- analyze_block_26(d)
results$block_27 <- analyze_block_27(d)
results$block_28 <- analyze_block_28(d)
results$block_29 <- analyze_block_29(d)
results$block_30 <- analyze_block_30(d)
results$block_31 <- analyze_block_31(d)
results$block_32 <- analyze_block_32(d)
results$block_33 <- analyze_block_33(d)
results$block_34 <- analyze_block_34(d)
results$block_35 <- analyze_block_35(d)
results$block_36 <- analyze_block_36(d)
results$block_37 <- analyze_block_37(d)
results$block_38 <- analyze_block_38(d)
results$block_39 <- analyze_block_39(d)
results$block_40 <- analyze_block_40(d)
results$block_41 <- analyze_block_41(d)
results$block_42 <- analyze_block_42(d)
results$block_43 <- analyze_block_43(d)
results$block_44 <- analyze_block_44(d)
results$block_45 <- analyze_block_45(d)
results$block_46 <- analyze_block_46(d)
results$block_47 <- analyze_block_47(d)
results$block_48 <- analyze_block_48(d)
results$block_49 <- analyze_block_49(d)
results$block_50 <- analyze_block_50(d)
results$block_51 <- analyze_block_51(d)
results$block_52 <- analyze_block_52(d)
results$block_53 <- analyze_block_53(d)
results$block_54 <- analyze_block_54(d)
results$block_55 <- analyze_block_55(d)
results$block_56 <- analyze_block_56(d)
results$block_57 <- analyze_block_57(d)
results$block_58 <- analyze_block_58(d)
results$block_59 <- analyze_block_59(d)
results$block_60 <- analyze_block_60(d)

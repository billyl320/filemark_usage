# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n, 0, 1)
  y[x4 == "A"] <- y[x4 == "A"] + 2
  data.frame(x1, x2, x3, x4, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  quantile(d$x1)
}

analyze_block_4 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_7 <- function(d) {
  summary(d$x2)
}

analyze_block_8 <- function(d) {
  sd(d$x2)
}

analyze_block_9 <- function(d) {
  quantile(d$x2)
}

analyze_block_10 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_11 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_12 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_13 <- function(d) {
  summary(d$x3)
}

analyze_block_14 <- function(d) {
  sd(d$x3)
}

analyze_block_15 <- function(d) {
  quantile(d$x3)
}

analyze_block_16 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_17 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_18 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_19 <- function(d) {
  table(d$x4)
}

analyze_block_20 <- function(d) {
  boxplot(y ~ x4, data = d)
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x4, data = d)
  summary(model)
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x2 + x4, data = d)
  summary(model)
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x3 + x4, data = d)
  summary(model)
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)
}

analyze_block_27 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_28 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_29 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(model)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)
}

analyze_block_34 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x4, mean)
}

analyze_block_35 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x4, mean)
}

analyze_block_36 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x4, mean)
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x1 + x2 + x4, data = d)
  summary(model)
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x3 + x4, data = d)
  summary(model)
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x2 + x3 + x4, data = d)
  summary(model)
}

analyze_block_40 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_41 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(model)
}

analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 * x2 * x3, data = d)
  summary(model)
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(model)
}

analyze_block_46 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_47 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x4, mean)
}

analyze_block_48 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 + x2 + x4, data = d)
  summary(model)
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x3 + x4, data = d)
  summary(model)
}

analyze_block_51 <- function(d) {
  model <- lm(y ~ x2 + x3 + x4, data = d)
  summary(model)
}

analyze_block_52 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_53 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x4, mean)
}

analyze_block_54 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1 + x2 + x4, data = d)
  summary(model)
}

analyze_block_56 <- function(d) {
  model <- lm(y ~ x1 + x3 + x4, data = d)
  summary(model)
}

analyze_block_57 <- function(d) {
  model <- lm(y ~ x2 + x3 + x4, data = d)
  summary(model)
}

analyze_block_58 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_59 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x4, mean)
}

analyze_block_60 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- analysis ----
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
results[[51]] <- analyze_block_51(d)
results[[52]] <- analyze_block_52(d)
results[[53]] <- analyze_block_53(d)
results[[54]] <- analyze_block_54(d)
results[[55]] <- analyze_block_55(d)
results[[56]] <- analyze_block_56(d)
results[[57]] <- analyze_block_57(d)
results[[58]] <- analyze_block_58(d)
results[[59]] <- analyze_block_59(d)
results[[60]] <- analyze_block_60(d)

# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 0.5)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x1)
}

analyze_block_4 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_7 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x1, data = d)
  predict(model, newdata = data.frame(x1 = 2))
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_11 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  sd(d$x2)
}

analyze_block_13 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_14 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_15 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_18 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_19 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_20 <- function(d) {
  hist(d$x3, na.rm = TRUE, breaks = 10)
}

analyze_block_21 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_22 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_25 <- function(d) {
  sd(d$x1)
}

analyze_block_26 <- function(d) {
  mean(d$x1)
}

analyze_block_27 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_28 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_29 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1, data = d)
  predict(model, newdata = data.frame(x1 = 2))
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_34 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  sd(d$x2)
}

analyze_block_36 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_37 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_38 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_41 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  hist(d$x3, na.rm = TRUE, breaks = 10)
}

analyze_block_44 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_45 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_48 <- function(d) {
  sd(d$x1)
}

analyze_block_49 <- function(d) {
  mean(d$x1)
}

analyze_block_50 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_51 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_52 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_53 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_54 <- function(d) {
  model <- lm(y ~ x1, data = d)
  predict(model, newdata = data.frame(x1 = 2))
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_56 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_57 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_58 <- function(d) {
  sd(d$x2)
}

analyze_block_59 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_60 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_61 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_62 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_63 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_64 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_65 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  hist(d$x3, na.rm = TRUE, breaks = 10)
}

analyze_block_67 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_68 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_69 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_70 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

# ---- main ----
d <- make_data()

# Apply the requested changes to blocks 25-35
analyze_block_25 <- function(d) {
  sd(d$x1)
}

analyze_block_26 <- function(d) {
  mean(d$x1)
}

analyze_block_27 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_28 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_29 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1, data = d)
  predict(model, newdata = data.frame(x1 = 2))
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1))
}

# Apply the requested changes to blocks 48-58
analyze_block_48 <- function(d) {
  sd(d$x1)
}

analyze_block_49 <- function(d) {
  mean(d$x1)
}

analyze_block_50 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_51 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_52 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_53 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_54 <- function(d) {
  model <- lm(y ~ x1, data = d)
  predict(model, newdata = data.frame(x1 = 2))
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_56 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1))
}

# Apply the requested changes to blocks 69-70
analyze_block_69 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_70 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

# Example usage (uncomment to run)
# analyze_block_1(d)
# analyze_block_2(d)
# analyze_block_3(d)
# analyze_block_4(d)
# analyze_block_5(d)
# analyze_block_6(d)
# analyze_block_7(d)
# analyze_block_8(d)
# analyze_block_9(d)
# analyze_block_10(d)
# analyze_block_11(d)
# analyze_block_12(d)
# analyze_block_13(d)
# analyze_block_14(d)
# analyze_block_15(d)
# analyze_block_16(d)
# analyze_block_17(d)
# analyze_block_18(d)
# analyze_block_19(d)
# analyze_block_20(d)
# analyze_block_21(d)
# analyze_block_22(d)
# analyze_block_23(d)
# analyze_block_24(d)
# analyze_block_25(d)
# analyze_block_26(d)
# analyze_block_27(d)
# analyze_block_28(d)
# analyze_block_29(d)
# analyze_block_30(d)
# analyze_block_31(d)
# analyze_block_32(d)
# analyze_block_33(d)
# analyze_block_34(d)
# analyze_block_35(d)
# analyze_block_36(d)
# analyze_block_37(d)
# analyze_block_38(d)
# analyze_block_39(d)
# analyze_block_40(d)
# analyze_block_41(d)
# analyze_block_42(d)
# analyze_block_43(d)
# analyze_block_44(d)
# analyze_block_45(d)
# analyze_block_46(d)
# analyze_block_47(d)
# analyze_block_48(d)
# analyze_block_49(d)
# analyze_block_50(d)
# analyze_block_51(d)
# analyze_block_52(d)
# analyze_block_53(d)
# analyze_block_54(d)
# analyze_block_55(d)
# analyze_block_56(d)
# analyze_block_57(d)
# analyze_block_58(d)
# analyze_block_59(d)
# analyze_block_60(d)
# analyze_block_61(d)
# analyze_block_62(d)
# analyze_block_63(d)
# analyze_block_64(d)
# analyze_block_65(d)
# analyze_block_66(d)
# analyze_block_67(d)
# analyze_block_68(d)
# analyze_block_69(d)
# analyze_block_70(d)

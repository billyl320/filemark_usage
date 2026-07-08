# ---- data generation ----
make_data <- function() {
  set.seed(42)
  
  n <- 1000
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  g <- sample(c("A", "B"), size = n, replace = TRUE, prob = c(0.6, 0.4))
  e <- rnorm(n, mean = 0, sd = 10)
  
  y <- 2 * x1 + 3 * x2 + 50 + e
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_3 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_4 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_5 <- function(d) {
  sd(d$x1)
}

analyze_block_6 <- function(d) {
  median(d$y)
}

analyze_block_7 <- function(d) {
  quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_9 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_10 <- function(d) {
  var(d$y)
}

analyze_block_11 <- function(d) {
  sd(d$x2)
}

analyze_block_12 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_15 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_17 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_20 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_22 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_24 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_25 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_27 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_28 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_29 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_30 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_32 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_34 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_35 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_37 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_39 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_40 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_42 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_44 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_45 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_47 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_48 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_49 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_50 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_51 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_52 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_53 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_54 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_55 <- function(d) {
  sum(d$x1 > 1)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)

# Print results for verification
print(res_1)
print(res_2)
print(coef(res_3))
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(summary(res_8)$coefficients)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(coef(res_14))
print(res_15)
print(summary(res_16)$coefficients)
print(res_17)
print(res_18)
print(coef(res_19))
print(res_20)
print(summary(res_21)$coefficients)
print(res_22)
print(res_23)
print(coef(res_24))
print(res_25)
print(res_26)
print(summary(res_27)$coefficients)
print(res_28)
print(res_29)
print(coef(res_30))
print(res_31)
print(summary(res_32)$coefficients)
print(res_33)
print(res_34)
print(coef(res_35))
print(res_36)
print(summary(res_36)$coefficients)
print(res_37)
print(res_38)
print(coef(res_39))
print(res_40)
print(summary(res_41)$coefficients)
print(res_42)
print(res_43)
print(coef(res_44))
print(res_45)
print(res_46)
print(summary(res_47)$coefficients)
print(res_48)
print(res_49)
print(coef(res_50))
print(res_51)
print(summary(res_52)$coefficients)
print(res_53)
print(res_54)
print(coef(res_55))

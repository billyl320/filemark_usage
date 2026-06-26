# ---- seed.R ----

make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n)
  x2 <- runif(n, min = 0, max = 10)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 3 + 2 * x1 + 0.5 * x2 + rnorm(n, sd = 1)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$y)
}

analyze_block_3 <- function(d) {
  sd(d$x2)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
  table(d$g)
}

analyze_block_6 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_7 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_8 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
  var(d$y)
}

analyze_block_10 <- function(d) {
  range(d$x2)
}

analyze_block_11 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_12 <- function(d) {
  d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
  summary(d$x3)
}

analyze_block_13 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_14 <- function(d) {
  cov(d$x1, d$x2)
}

analyze_block_15 <- function(d) {
  cor.test(d$x1, d$x2)
}

analyze_block_16 <- function(d) {
  lm(y ~ x1 + I(x2^2), data = d)
}

analyze_block_17 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_19 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_21 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_22 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_24 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_26 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_27 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_29 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_31 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_32 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_34 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_36 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_37 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_39 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_41 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_44 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_46 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_47 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_49 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_51 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_52 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_53 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_54 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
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
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
print(res_29)
print(res_30)
print(res_31)
print(res_32)
print(res_33)
print(res_34)
print(res_35)
print(res_36)
print(res_37)
print(res_38)
print(res_39)
print(res_40)
print(res_41)
print(res_42)
print(res_43)
print(res_44)
print(res_45)
print(res_46)
print(res_47)
print(res_48)
print(res_49)
print(res_50)
print(res_51)
print(res_52)
print(res_53)
print(res_54)
print(res_55)

# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x2)
}

analyze_block_4 <- function(d) {
  table(d$x3)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_7 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)$coefficients
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_14 <- function(d) {
  hist(d$x1)
}

analyze_block_15 <- function(d) {
  hist(d$x2)
}

analyze_block_16 <- function(d) {
  hist(d$y)
}

analyze_block_17 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_18 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_19 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_20 <- function(d) {
  boxplot(d$y ~ d$x3)
}

analyze_block_21 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_22 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_23 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_24 <- function(d) {
  mean(d$x3)
}

analyze_block_25 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_26 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_27 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_28 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_29 <- function(d) {
  mean(d$x3)
}

analyze_block_30 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_31 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_32 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_33 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_34 <- function(d) {
  mean(d$x3)
}

analyze_block_35 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_36 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_37 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_38 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_39 <- function(d) {
  mean(d$x3)
}

analyze_block_40 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_41 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_42 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_43 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_44 <- function(d) {
  mean(d$x3)
}

analyze_block_45 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_46 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_47 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_48 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_49 <- function(d) {
  mean(d$x3)
}

analyze_block_50 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_51 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_52 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_53 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_54 <- function(d) {
  mean(d$x3)
}

analyze_block_55 <- function(d) {
  cor(d$x1, d$y)
}

# ---- main ----
set.seed(123)
d <- make_data()

res1 <- analyze_block_1(d)
print(res1)
res2 <- analyze_block_2(d)
print(res2)
res3 <- analyze_block_3(d)
print(res3)
res4 <- analyze_block_4(d)
print(res4)
res5 <- analyze_block_5(d)
print(res5)
res6 <- analyze_block_6(d)
print(res6)
res7 <- analyze_block_7(d)
print(res7)
res8 <- analyze_block_8(d)
print(res8)
res9 <- analyze_block_9(d)
print(res9)
res10 <- analyze_block_10(d)
print(res10)
res11 <- analyze_block_11(d)
print(res11)
res12 <- analyze_block_12(d)
print(res12)
res13 <- analyze_block_13(d)
print(res13)
res14 <- analyze_block_14(d)
res15 <- analyze_block_15(d)
res16 <- analyze_block_16(d)
res17 <- analyze_block_17(d)
res18 <- analyze_block_18(d)
res19 <- analyze_block_19(d)
res20 <- analyze_block_20(d)
res21 <- analyze_block_21(d)
print(res21)
res22 <- analyze_block_22(d)
print(res22)
res23 <- analyze_block_23(d)
print(res23)
res24 <- analyze_block_24(d)
print(res24)
res25 <- analyze_block_25(d)
print(res25)
res26 <- analyze_block_26(d)
print(res26)
res27 <- analyze_block_27(d)
print(res27)
res28 <- analyze_block_28(d)
print(res28)
res29 <- analyze_block_29(d)
print(res29)
res30 <- analyze_block_30(d)
print(res30)
res31 <- analyze_block_31(d)
print(res31)
res32 <- analyze_block_32(d)
print(res32)
res33 <- analyze_block_33(d)
print(res33)
res34 <- analyze_block_34(d)
print(res34)
res35 <- analyze_block_35(d)
print(res35)
res36 <- analyze_block_36(d)
print(res36)
res37 <- analyze_block_37(d)
print(res37)
res38 <- analyze_block_38(d)
print(res38)
res39 <- analyze_block_39(d)
print(res39)
res40 <- analyze_block_40(d)
print(res40)
res41 <- analyze_block_41(d)
print(res41)
res42 <- analyze_block_42(d)
print(res42)
res43 <- analyze_block_43(d)
print(res43)
res44 <- analyze_block_44(d)
print(res44)
res45 <- analyze_block_45(d)
print(res45)
res46 <- analyze_block_46(d)
print(res46)
res47 <- analyze_block_47(d)
print(res47)
res48 <- analyze_block_48(d)
print(res48)
res49 <- analyze_block_49(d)
print(res49)
res50 <- analyze_block_50(d)
print(res50)
res51 <- analyze_block_51(d)
print(res51)
res52 <- analyze_block_52(d)
print(res52)
res53 <- analyze_block_53(d)
print(res53)
res54 <- analyze_block_54(d)
print(res54)
res55 <- analyze_block_55(d)
print(res55)

# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2 + 1.5 * x1 - 0.8 * x2 + (x3 == "B") * 0.5 + rnorm(n, 0, 1)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  table(d$x3)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_7 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  aggregate(y ~ x3, data = d, mean)
}

analyze_block_12 <- function(d) {
  aggregate(y ~ x3, data = d, sd)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_15 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1_sq, data = d)
  summary(model)$coefficients
}

analyze_block_16 <- function(d) {
  d$x2_sq <- d$x2^2
  model <- lm(y ~ x2_sq, data = d)
  summary(model)$coefficients
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x1 + x2 + x1:x2, data = d)
  summary(model)$coefficients
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1 + x3 + x1:x3, data = d)
  summary(model)$coefficients
}

analyze_block_19 <- function(d) {
  model <- lm(y ~ x2 + x3 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_21 <- function(d) {
  hist(d$x1)
}

analyze_block_22 <- function(d) {
  hist(d$x2)
}

analyze_block_23 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_24 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_25 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_26 <- function(d) {
  boxplot(y ~ x3, data = d)
}

analyze_block_27 <- function(d) {
  sd(d$y)
}

analyze_block_28 <- function(d) {
  quantile(d$y)
}

analyze_block_29 <- function(d) {
  model <- lm(y ~ x1, data = d)
  anova(model)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x2, data = d)
  anova(model)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  anova(model)
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  anova(model)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  anova(model)
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_35 <- function(d) {
  d$x1_abs <- abs(d$x1)
  model <- lm(y ~ x1_abs, data = d)
  summary(model)$coefficients
}

analyze_block_36 <- function(d) {
  d$x2_abs <- abs(d$x2)
  model <- lm(y ~ x2_abs, data = d)
  summary(model)$coefficients
}

analyze_block_37 <- function(d) {
  d$x1_cubed <- d$x1^3
  model <- lm(y ~ x1_cubed, data = d)
  summary(model)$coefficients
}

analyze_block_38 <- function(d) {
  d$x2_cubed <- d$x2^3
  model <- lm(y ~ x2_cubed, data = d)
  summary(model)$coefficients
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x1 + x2 + x1^2 + x2^2, data = d)
  summary(model)$coefficients
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x3 + x1^2 + x3^2, data = d)
  summary(model)$coefficients
}

analyze_block_41 <- function(d) {
  model <- lm(y ~ x2 + x3 + x2^2 + x3^2, data = d)
  summary(model)$coefficients
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2 + x1^2 + x2^2 + x1:x2, data = d)
  summary(model)$coefficients
}

analyze_block_43 <- function(d) {
  model <- lm(y ~ x1 + x3 + x1^2 + x3^2 + x1:x3, data = d)
  summary(model)$coefficients
}

analyze_block_44 <- function(d) {
  model <- lm(y ~ x2 + x3 + x2^2 + x3^2 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1:x2 + x1:x3 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_46 <- function(d) {
  d$x1_log <- log(abs(d$x1))
  model <- lm(y ~ x1_log, data = d)
  summary(model)$coefficients
}

analyze_block_47 <- function(d) {
  d$x2_log <- log(abs(d$x2))
  model <- lm(y ~ x2_log, data = d)
  summary(model)$coefficients
}

analyze_block_48 <- function(d) {
  d$x1_exp <- exp(d$x1)
  model <- lm(y ~ x1_exp, data = d)
  summary(model)$coefficients
}

analyze_block_49 <- function(d) {
  d$x2_exp <- exp(d$x2)
  model <- lm(y ~ x2_exp, data = d)
  summary(model)$coefficients
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x2 + x1_exp + x2_exp, data = d)
  summary(model)$coefficients
}

# ---- main ----

# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2 + 1.5 * x1 - 0.8 * x2 + (x3 == "B") * 0.5 + rnorm(n, 0, 1)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  table(d$x3)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_7 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  aggregate(y ~ x3, data = d, mean)
}

analyze_block_12 <- function(d) {
  aggregate(y ~ x3, data = d, sd)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_15 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1_sq, data = d)
  summary(model)$coefficients
}

analyze_block_16 <- function(d) {
  d$x2_sq <- d$x2^2
  model <- lm(y ~ x2_sq, data = d)
  summary(model)$coefficients
}

analyze_block_17 <- function(d) {
  d$x1_abs <- abs(d$x1)
  model <- lm(y ~ x1_abs, data = d)
  summary(model)$coefficients
}

analyze_block_18 <- function(d) {
  d$x2_abs <- abs(d$x2)
  model <- lm(y ~ x2_abs, data = d)
  summary(model)$coefficients
}

analyze_block_19 <- function(d) {
  d$x1_cubed <- d$x1^3
  model <- lm(y ~ x1_cubed, data = d)
  summary(model)$coefficients
}

analyze_block_20 <- function(d) {
  d$x2_cubed <- d$x2^3
  model <- lm(y ~ x2_cubed, data = d)
  summary(model)$coefficients
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x2 + x1^2 + x2^2, data = d)
  summary(model)$coefficients
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x3 + x1^2 + x3^2, data = d)
  summary(model)$coefficients
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x2 + x3 + x2^2 + x3^2, data = d)
  summary(model)$coefficients
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x2 + x1^2 + x2^2 + x1:x2, data = d)
  summary(model)$coefficients
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x1 + x3 + x1^2 + x3^2 + x1:x3, data = d)
  summary(model)$coefficients
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x2 + x3 + x2^2 + x3^2 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1^2 + x2^2 + x3^2 + x1:x2 + x1:x3 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_28 <- function(d) {
  d$x1_log <- log(abs(d$x1))
  model <- lm(y ~ x1_log, data = d)
  summary(model)$coefficients
}

analyze_block_29 <- function(d) {
  d$x2_log <- log(abs(d$x2))
  model <- lm(y ~ x2_log, data = d)
  summary(model)$coefficients
}

analyze_block_30 <- function(d) {
  d$x1_exp <- exp(d$x1)
  model <- lm(y ~ x1_exp, data = d)
  summary(model)$coefficients
}

analyze_block_31 <- function(d) {
  d$x2_exp <- exp(d$x2)
  model <- lm(y ~ x2_exp, data = d)
  summary(model)$coefficients
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2 + x1_exp + x2_exp, data = d)
  summary(model)$coefficients
}

# ---- main ----

data <- make_data()

# Example usage:
result1 <- analyze_block_1(data)
print(result1)

result2 <- analyze_block_2(data)
print(result2)

result3 <- analyze_block_3(data)
print(result3)

result4 <- analyze_block_4(data)
print(result4)

result5 <- analyze_block_5(data)
print(result5)

result6 <- analyze_block_6(data)
print(result6)

result7 <- analyze_block_7(data)
print(result7)

result8 <- analyze_block_8(data)
print(result8)

result9 <- analyze_block_9(data)
print(result9)

result10 <- analyze_block_10(data)
print(result10)

result11 <- analyze_block_11(data)
print(result11)

result12 <- analyze_block_12(data)
print(result12)

result13 <- analyze_block_13(data)
print(result13)

result14 <- analyze_block_14(data)
print(result14)

result15 <- analyze_block_15(data)
print(result15)

result16 <- analyze_block_16(data)
print(result16)

result17 <- analyze_block_17(data)
print(result17)

result18 <- analyze_block_18(data)
print(result18)

result19 <- analyze_block_19(data)
print(result19)

result20 <- analyze_block_20(data)
print(result20)

result21 <- analyze_block_21(data)
print(result21)

result22 <- analyze_block_22(data)
print(result22)

result23 <- analyze_block_23(data)
print(result23)

result24 <- analyze_block_24(data)
print(result24)

result25 <- analyze_block_25(data)
print(result25)

result26 <- analyze_block_26(data)
print(result26)

result27 <- analyze_block_27(data)
print(result27)

result28 <- analyze_block_28(data)
print(result28)

result29 <- analyze_block_29(data)
print(result29)

result30 <- analyze_block_30(data)
print(result30)

result31 <- analyze_block_31(data)
print(result31)

result32 <- analyze_block_32(data)
print(result32)

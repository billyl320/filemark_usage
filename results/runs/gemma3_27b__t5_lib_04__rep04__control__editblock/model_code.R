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
  sd(d$x2)
}

analyze_block_5 <- function(d) {
  table(d$x3)
}

analyze_block_6 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_7 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_8 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)$coefficients
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_16 <- function(d) {
  mean(d$x1[d$x3 == 1])
}

analyze_block_17 <- function(d) {
  mean(d$x1[d$x3 == 0])
}

analyze_block_18 <- function(d) {
  mean(d$x2[d$x3 == 1])
}

analyze_block_19 <- function(d) {
  mean(d$x2[d$x3 == 0])
}

analyze_block_20 <- function(d) {
  sd(d$y)
}

analyze_block_21 <- function(d) {
  # Standardize x1
  x1_standardized <- d$x1 / sd(d$x1)
  sd(x1_standardized) # Should be 1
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
  mean(d$x1[d$y > 0])
}

analyze_block_25 <- function(d) {
  mean(d$x2[d$y > 0])
}

analyze_block_26 <- function(d) {
  mean(d$x1[d$y <= 0])
}

analyze_block_27 <- function(d) {
  mean(d$x2[d$y <= 0])
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients
}

analyze_block_29 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2, data = d)
  summary(model)$coefficients
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x3, data = d)
  summary(model)$coefficients
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_35 <- function(d) {
  model <- lm(y ~ x1 + x2 + I(x1^2), data = d)
  summary(model)$coefficients
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x2 + I(x2^2), data = d)
  summary(model)$coefficients
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x1 + x2 + I(x3^2), data = d)
  summary(model)$coefficients
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d)
  summary(model)$coefficients
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x1 + x2 + I(x1^2) + I(x3^2), data = d)
  summary(model)$coefficients
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2 + I(x2^2) + I(x3^2), data = d)
  summary(model)$coefficients
}

analyze_block_41 <- function(d) {
  # Standardize x1
  x1_standardized <- d$x1 / sd(d$x1)
  sd(x1_standardized) # Should be 1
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
  mean(d$x1[d$y > 0])
}

analyze_block_45 <- function(d) {
  mean(d$x2[d$y > 0])
}

analyze_block_46 <- function(d) {
  mean(d$x1[d$y <= 0])
}

analyze_block_47 <- function(d) {
  mean(d$x2[d$y <= 0])
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_51 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2, data = d)
  summary(model)$coefficients
}

analyze_block_52 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x3, data = d)
  summary(model)$coefficients
}

analyze_block_53 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_54 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2:x3, data = d)
  summary(model)$coefficients
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1 + x2 + I(x1^2), data = d)
  summary(model)$coefficients
}

# ---- main ----
set.seed(123)
data <- make_data()

# Run the analyses
results <- list(
  block1 = analyze_block_1(data),
  block2 = analyze_block_2(data),
  block3 = analyze_block_3(data),
  block4 = analyze_block_4(data),
  block5 = analyze_block_5(data),
  block6 = analyze_block_6(data),
  block7 = analyze_block_7(data),
  block8 = analyze_block_8(data),
  block9 = analyze_block_9(data),
  block10 = analyze_block_10(data),
  block11 = analyze_block_11(data),
  block12 = analyze_block_12(data),
  block13 = analyze_block_13(data),
  block14 = analyze_block_14(data),
  block15 = analyze_block_15(data),
  block16 = analyze_block_16(data),
  block17 = analyze_block_17(data),
  block18 = analyze_block_18(data),
  block19 = analyze_block_19(data),
  block20 = analyze_block_20(data),
  block21 = analyze_block_21(data),
  block22 = analyze_block_22(data),
  block23 = analyze_block_23(data),
  block24 = analyze_block_24(data),
  block25 = analyze_block_25(data),
  block26 = analyze_block_26(data),
  block27 = analyze_block_27(data),
  block28 = analyze_block_28(data),
  block29 = analyze_block_29(data),
  block30 = analyze_block_30(data),
  block31 = analyze_block_31(data),
  block32 = analyze_block_32(data),
  block33 = analyze_block_33(data),
  block34 = analyze_block_34(data),
  block35 = analyze_block_35(data),
  block36 = analyze_block_36(data),
  block37 = analyze_block_37(data),
  block38 = analyze_block_38(data),
  block39 = analyze_block_39(data),
  block40 = analyze_block_40(data),
  block41 = analyze_block_41(data),
  block42 = analyze_block_42(data),
  block43 = analyze_block_43(data),
  block44 = analyze_block_44(data),
  block45 = analyze_block_45(data),
  block46 = analyze_block_46(data),
  block47 = analyze_block_47(data),
  block48 = analyze_block_48(data),
  block49 = analyze_block_49(data),
  block50 = analyze_block_50(data),
  block51 = analyze_block_51(data),
  block52 = analyze_block_52(data),
  block53 = analyze_block_53(data),
  block54 = analyze_block_54(data),
  block55 = analyze_block_55(data)
)

# Print the results (optional)
print(results)

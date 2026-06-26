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
  cor(d$x3, d$y)
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)$coefficients
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_15 <- function(d) {
  hist(d$x1)
}

analyze_block_16 <- function(d) {
  hist(d$x2)
}

analyze_block_17 <- function(d) {
  hist(d$y)
}

analyze_block_18 <- function(d) {
  boxplot(d$x1)
}

analyze_block_19 <- function(d) {
  boxplot(d$x2)
}

analyze_block_20 <- function(d) {
  boxplot(d$y)
}

analyze_block_21 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_22 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std)
}

analyze_block_23 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_24 <- function(d) {
  # Count observations with x2 > 1
  sum(d$x2 > 1)
}

analyze_block_25 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_26 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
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
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_30 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_31 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_32 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_33 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_34 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_35 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_36 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_37 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_38 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_39 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_40 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_41 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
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
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_45 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_46 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_47 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_48 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_49 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_50 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  mean(x1_std)
}

analyze_block_51 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_52 <- function(d) {
  # Linear model with x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

# ---- main ----
set.seed(123)
d <- make_data()

# Print results for each block
print("Block 1:")
print(analyze_block_1(d))

print("Block 2:")
print(analyze_block_2(d))

print("Block 3:")
print(analyze_block_3(d))

print("Block 4:")
print(analyze_block_4(d))

print("Block 5:")
print(analyze_block_5(d))

print("Block 6:")
print(analyze_block_6(d))

print("Block 7:")
print(analyze_block_7(d))

print("Block 8:")
print(analyze_block_8(d))

print("Block 9:")
print(analyze_block_9(d))

print("Block 10:")
print(analyze_block_10(d))

print("Block 11:")
print(analyze_block_11(d))

print("Block 12:")
print(analyze_block_12(d))

print("Block 13:")
print(analyze_block_13(d))

print("Block 14:")
print(analyze_block_14(d))

print("Block 15:")
print(analyze_block_15(d))

print("Block 16:")
print(analyze_block_16(d))

print("Block 17:")
print(analyze_block_17(d))

print("Block 18:")
print(analyze_block_18(d))

print("Block 19:")
print(analyze_block_19(d))

print("Block 20:")
print(analyze_block_20(d))

print("Block 21:")
print(analyze_block_21(d))

print("Block 22:")
print(analyze_block_22(d))

print("Block 23:")
print(analyze_block_23(d))

print("Block 24:")
print(analyze_block_24(d))

print("Block 25:")
print(analyze_block_25(d))

print("Block 26:")
print(analyze_block_26(d))

print("Block 27:")
print(analyze_block_27(d))

print("Block 28:")
print(analyze_block_28(d))

print("Block 29:")
print(analyze_block_29(d))

print("Block 30:")
print(analyze_block_30(d))

print("Block 31:")
print(analyze_block_31(d))

print("Block 32:")
print(analyze_block_32(d))

print("Block 33:")
print(analyze_block_33(d))

print("Block 34:")
print(analyze_block_34(d))

print("Block 35:")
print(analyze_block_35(d))

print("Block 36:")
print(analyze_block_36(d))

print("Block 37:")
print(analyze_block_37(d))

print("Block 38:")
print(analyze_block_38(d))

print("Block 39:")
print(analyze_block_39(d))

print("Block 40:")
print(analyze_block_40(d))

print("Block 41:")
print(analyze_block_41(d))

print("Block 42:")
print(analyze_block_42(d))

print("Block 43:")
print(analyze_block_43(d))

print("Block 44:")
print(analyze_block_44(d))

print("Block 45:")
print(analyze_block_45(d))

print("Block 46:")
print(analyze_block_46(d))

print("Block 47:")
print(analyze_block_47(d))

print("Block 48:")
print(analyze_block_48(d))

print("Block 49:")
print(analyze_block_49(d))

print("Block 50:")
print(analyze_block_50(d))

print("Block 51:")
print(analyze_block_51(d))

print("Block 52:")
print(analyze_block_52(d))

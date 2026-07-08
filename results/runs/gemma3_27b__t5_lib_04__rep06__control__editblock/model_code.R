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
  lm(y ~ x1, data = d)
}

analyze_block_10 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_11 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_12 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_13 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_14 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_15 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 1]
}

analyze_block_17 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 1]
}

analyze_block_18 <- function(d) {
  summary(lm(y ~ x3, data = d))$coefficients[2, 1]
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 1]
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))$coefficients[2, 1]
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))$coefficients[2, 1]
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 1]
}

analyze_block_23 <- function(d) {
  sd(d$x1)
}

analyze_block_24 <- function(d) {
  sd(d$x2)
}

analyze_block_25 <- function(d) {
  sd(d$x3)
}

analyze_block_26 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_27 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_28 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_29 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_30 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_31 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_32 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_33 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_34 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_35 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_36 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_37 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_38 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_39 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_40 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_41 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_42 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_43 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_44 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_45 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_46 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_47 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_48 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_49 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_50 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_51 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_52 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_53 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_54 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_55 <- function(d) {
  # Linear model with x1 and x2
  lm(y ~ x1 + x2, data = d)
}


# ---- main ----
set.seed(123)
d <- make_data()

# Run the analyses
results <- list(
  block1 = analyze_block_1(d),
  block2 = analyze_block_2(d),
  block3 = analyze_block_3(d),
  block4 = analyze_block_4(d),
  block5 = analyze_block_5(d),
  block6 = analyze_block_6(d),
  block7 = analyze_block_7(d),
  block8 = analyze_block_8(d),
  block9 = analyze_block_9(d),
  block10 = analyze_block_10(d),
  block11 = analyze_block_11(d),
  block12 = analyze_block_12(d),
  block13 = analyze_block_13(d),
  block14 = analyze_block_14(d),
  block15 = analyze_block_15(d),
  block16 = analyze_block_16(d),
  block17 = analyze_block_17(d),
  block18 = analyze_block_18(d),
  block19 = analyze_block_19(d),
  block20 = analyze_block_20(d),
  block21 = analyze_block_21(d),
  block22 = analyze_block_22(d),
  block23 = analyze_block_23(d),
  block24 = analyze_block_24(d),
  block25 = analyze_block_25(d),
  block26 = analyze_block_26(d),
  block27 = analyze_block_27(d),
  block28 = analyze_block_28(d),
  block29 = analyze_block_29(d),
  block30 = analyze_block_30(d),
  block31 = analyze_block_31(d),
  block32 = analyze_block_32(d),
  block33 = analyze_block_33(d),
  block34 = analyze_block_34(d),
  block35 = analyze_block_35(d),
  block36 = analyze_block_36(d),
  block37 = analyze_block_37(d),
  block38 = analyze_block_38(d),
  block39 = analyze_block_39(d),
  block40 = analyze_block_40(d),
  block41 = analyze_block_41(d),
  block42 = analyze_block_42(d),
  block43 = analyze_block_43(d),
  block44 = analyze_block_44(d),
  block45 = analyze_block_45(d),
  block46 = analyze_block_46(d),
  block47 = analyze_block_47(d),
  block48 = analyze_block_48(d),
  block49 = analyze_block_49(d),
  block50 = analyze_block_50(d),
  block51 = analyze_block_51(d),
  block52 = analyze_block_52(d),
  block53 = analyze_block_53(d),
  block54 = analyze_block_54(d),
  block55 = analyze_block_55(d)
)

# Print the results
print(results)

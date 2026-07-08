# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  y[sample(1:n, 10)] <- NA  # Introduce some missing values
  data.frame(x1, x2, x3, x4, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_4 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_6 <- function(d) {
  table(d$x4)
}

analyze_block_7 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_8 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_9 <- function(d) {
  d$y[d$x4 == "A"]
}

analyze_block_10 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_11 <- function(d) {
  mean(d$x2)
}

analyze_block_12 <- function(d) {
  sd(d$x3)
}

analyze_block_13 <- function(d) {
  quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_14 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_15 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_16 <- function(d) {
  table(d$x4)
}

analyze_block_17 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_19 <- function(d) {
  d$y[d$x4 == "B"]
}

analyze_block_20 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_21 <- function(d) {
  mean(d$x1)
}

analyze_block_22 <- function(d) {
  sd(d$x1)
}

analyze_block_23 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_24 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_25 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_26 <- function(d) {
  table(d$x4)
}

analyze_block_27 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_28 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_29 <- function(d) {
  d$y[d$x4 == "C"]
}

analyze_block_30 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_31 <- function(d) {
  mean(d$x3)
}

analyze_block_32 <- function(d) {
  sd(d$x1)
}

analyze_block_33 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75))
}

analyze_block_34 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_35 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_36 <- function(d) {
  table(d$x4)
}

analyze_block_37 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_39 <- function(d) {
  d$y[d$x4 == "A"]
}

analyze_block_40 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_41 <- function(d) {
  mean(d$x2)
}

analyze_block_42 <- function(d) {
  sd(d$x3)
}

analyze_block_43 <- function(d) {
  quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_44 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_45 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_46 <- function(d) {
  table(d$x4)
}

analyze_block_47 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_48 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_49 <- function(d) {
  d$y[d$x4 == "B"]
}

analyze_block_50 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_51 <- function(d) {
  mean(d$x1)
}

analyze_block_52 <- function(d) {
  sd(d$x1)
}

analyze_block_53 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_54 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_55 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_56 <- function(d) {
  table(d$x4)
}

analyze_block_57 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_58 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_59 <- function(d) {
  d$y[d$x4 == "C"]
}

analyze_block_60 <- function(d) {
  lm(y ~ x3 + x1, data = d)
}

analyze_block_61 <- function(d) {
  mean(d$x3)
}

analyze_block_62 <- function(d) {
  sd(d$x1)
}

analyze_block_63 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75))
}

analyze_block_64 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_65 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_66 <- function(d) {
  table(d$x4)
}

analyze_block_67 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_69 <- function(d) {
  d$y[d$x4 == "A"]
}

analyze_block_70 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

# Modified functions to address the requirements
analyze_block_71 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_72 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
  aggregate(y ~ x4, data = d, FUN = mean, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_75 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

# ---- main ----
set.seed(42)
d <- make_data()

print("Block 1:")
print(analyze_block_1(d))

print("Block 2:")
print(analyze_block_2(d))

print("Block 3:")
print(analyze_block_3(d))

print("Block 4:")
plot(hist(d$x1, breaks = 10))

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
plot(hist(d$x2, breaks = 10))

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
plot(hist(d$x1, breaks = 10))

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
plot(hist(d$x3, breaks = 10))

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
plot(hist(d$x2, breaks = 10))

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

print("Block 53:")
print(analyze_block_53(d))

print("Block 54:")
plot(hist(d$x1, breaks = 10))

print("Block 55:")
print(analyze_block_55(d))

print("Block 56:")
print(analyze_block_56(d))

print("Block 57:")
print(analyze_block_57(d))

print("Block 58:")
print(analyze_block_58(d))

print("Block 59:")
print(analyze_block_59(d))

print("Block 60:")
print(analyze_block_60(d))

print("Block 71:")
print(analyze_block_71(d))

print("Block 72:")
print(analyze_block_72(d))

print("Block 73:")
print(analyze_block_73(d))

print("Block 74:")
print(analyze_block_74(d))

print("Block 75:")
print(analyze_block_75(d))

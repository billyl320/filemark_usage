# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n, 0, 1)
  d <- data.frame(y, x1, x2, x3)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_2 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_3 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_4 <- function(d) {
  return(cor(d$x1, d$x2))
}

analyze_block_5 <- function(d) {
  return(cor(d$x1, d$y))
}

analyze_block_6 <- function(d) {
  return(cor(d$x2, d$y))
}

analyze_block_7 <- function(d) {
  return(cor(d$x3, d$y))
}

analyze_block_8 <- function(d) {
  return(mean(d$x1))
}

analyze_block_9 <- function(d) {
  return(sd(d$x1))
}

analyze_block_10 <- function(d) {
  return(mean(d$x2))
}

analyze_block_11 <- function(d) {
  return(sd(d$x2))
}

analyze_block_12 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_14 <- function(d) {
  return(mean(d$y))
}

analyze_block_15 <- function(d) {
  return(sd(d$y))
}

analyze_block_16 <- function(d) {
  return(quantile(d$x1, 0.25))
}

analyze_block_17 <- function(d) {
  return(quantile(d$x1, 0.75))
}

analyze_block_18 <- function(d) {
  return(quantile(d$x2, 0.25))
}

analyze_block_19 <- function(d) {
  return(quantile(d$x2, 0.75))
}

analyze_block_20 <- function(d) {
  return(quantile(d$x3, 0.25, na.rm = TRUE))
}

analyze_block_21 <- function(d) {
  return(quantile(d$x3, 0.75, na.rm = TRUE))
}

analyze_block_22 <- function(d) {
  return(sum(is.na(d$x3)))
}

analyze_block_23 <- function(d) {
  return(table(d$x1 > 0))
}

analyze_block_24 <- function(d) {
  return(table(d$x2 > 0))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: divide by sd, not var
  return(summary(z))
}

analyze_block_26 <- function(d) {
  return(hist(d$x1, breaks = 10))
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

analyze_block_28 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_29 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_30 <- function(d) {
  return(plot(d$x3, d$y))
}

analyze_block_31 <- function(d) {
  return(boxplot(d$x1))
}

analyze_block_32 <- function(d) {
  return(boxplot(d$x2))
}

analyze_block_33 <- function(d) {
  return(boxplot(d$x3, main = "x3 with NA"))
}

analyze_block_34 <- function(d) {
  return(pairs(d))
}

analyze_block_35 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_36 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_37 <- function(d) {
  return(summary(lm(y ~ x3, data = d)))
}

analyze_block_38 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_39 <- function(d) {
  return(summary(lm(y ~ x1 * x2, data = d)))
}

analyze_block_40 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x1*x2, data = d)))
}

analyze_block_41 <- function(d) {
  return(library(ggplot2))
}

analyze_block_42 <- function(d) {
  return(ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm"))
}

analyze_block_43 <- function(d) {
  return(ggplot(d, aes(x = x2, y = y)) + geom_point() + geom_smooth(method = "lm"))
}

analyze_block_44 <- function(d) {
  return(ggplot(d, aes(x = x3, y = y)) + geom_point() + geom_smooth(method = "lm"))
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: divide by sd, not var
  return(summary(z))
}

analyze_block_46 <- function(d) {
  return(hist(d$y, breaks = 10))
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # Corrected: use na.rm = TRUE
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

analyze_block_49 <- function(d) {
  return(table(d$x1 > 0))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: divide by sd, not var
  return(summary(z))
}

analyze_block_51 <- function(d) {
  return(table(d$x2 > 0))
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

analyze_block_53 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

analyze_block_54 <- function(d) {
  return(table(d$x3 > 0, useNA = "no"))
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: divide by sd, not var
  return(summary(z))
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

print("Block 53:")
print(analyze_block_53(d))

print("Block 54:")
print(analyze_block_54(d))

print("Block 55:")
print(analyze_block_55(d))

# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  d <- data.frame(x1, x2, x3, y)
  return(d)
}

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(summary(m))
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m))
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  return(summary(m))
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1*x2), data = d)
  return(summary(m))
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + I(x1^2), data = d)
  return(summary(m))
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + I(x1^2), data = d)
  return(summary(m))
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + I(x2^2), data = d)
  return(summary(m))
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + I(x3^2), data = d)
  return(summary(m))
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1*x3), data = d)
  return(summary(m))
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x2*x3), data = d)
  return(summary(m))
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1*x2*x3), data = d)
  return(summary(m))
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + I(x1^2) + x2 + I(x2^2), data = d)
  return(summary(m))
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + I(x1^2) + x2 + I(x2^2) + x3, data = d)
  return(summary(m))
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + I(x1^3), data = d)
  return(summary(m))
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + I(x1^3) + x2, data = d)
  return(summary(m))
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + I(x1^3) + x2 + I(x2^3), data = d)
  return(summary(m))
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + I(x1^3) + x2 + I(x2^3) + x3, data = d)
  return(summary(m))
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + I(log(x1)), data = d)
  return(summary(m))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + I(log(x1)) + x2, data = d)
  return(summary(m))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + I(log(x1)) + x2 + I(log(x2)), data = d)
  return(summary(m))
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + I(log(x1)) + x2 + I(log(x2)) + x3, data = d)
  return(summary(m))
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + I(exp(x1)), data = d)
  return(summary(m))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + I(exp(x1)) + x2, data = d)
  return(summary(m))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + I(exp(x1)) + x2 + I(exp(x2)), data = d)
  return(summary(m))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + I(exp(x1)) + x2 + I(exp(x2)) + x3, data = d)
  return(summary(m))
}

analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  m <- lm(y ~ z, data = d)
  return(summary(m))
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + x2, data = d)
  return(summary(m))
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + x2 + x3, data = d)
  return(summary(m))
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z * x2, data = d)
  return(summary(m))
}

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + x2 + I(z*x2), data = d)
  return(summary(m))
}

analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^2), data = d)
  return(summary(m))
}

analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^2) + x2, data = d)
  return(summary(m))
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^2) + x2 + I(x2^2), data = d)
  return(summary(m))
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^2) + x2 + I(x2^2) + x3, data = d)
  return(summary(m))
}

analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^3), data = d)
  return(summary(m))
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^3) + x2, data = d)
  return(summary(m))
}

analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^3) + x2 + I(x2^3), data = d)
  return(summary(m))
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(z^3) + x2 + I(x2^3) + x3, data = d)
  return(summary(m))
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(y ~ z + I(log(z)), data = d)
  return(summary(m))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the functions
results <- list()
results$block1 <- analyze_block_1(d)
results$block2 <- analyze_block_2(d)
results$block3 <- analyze_block_3(d)
results$block4 <- analyze_block_4(d)
results$block5 <- analyze_block_5(d)
results$block6 <- analyze_block_6(d)
results$block7 <- analyze_block_7(d)
results$block8 <- analyze_block_8(d)
results$block9 <- analyze_block_9(d)
results$block10 <- analyze_block_10(d)
results$block11 <- analyze_block_11(d)
results$block12 <- analyze_block_12(d)
results$block13 <- analyze_block_13(d)
results$block14 <- analyze_block_14(d)
results$block15 <- analyze_block_15(d)
results$block16 <- analyze_block_16(d)
results$block17 <- analyze_block_17(d)
results$block18 <- analyze_block_18(d)
results$block19 <- analyze_block_19(d)
results$block20 <- analyze_block_20(d)
results$block21 <- analyze_block_21(d)
results$block22 <- analyze_block_22(d)
results$block23 <- analyze_block_23(d)
results$block24 <- analyze_block_24(d)
results$block25 <- analyze_block_25(d)
results$block26 <- analyze_block_26(d)
results$block27 <- analyze_block_27(d)
results$block28 <- analyze_block_28(d)
results$block29 <- analyze_block_29(d)
results$block30 <- analyze_block_30(d)
results$block31 <- analyze_block_31(d)
results$block32 <- analyze_block_32(d)
results$block33 <- analyze_block_33(d)
results$block34 <- analyze_block_34(d)
results$block35 <- analyze_block_35(d)
results$block36 <- analyze_block_36(d)
results$block37 <- analyze_block_37(d)
results$block38 <- analyze_block_38(d)
results$block39 <- analyze_block_39(d)
results$block40 <- analyze_block_40(d)

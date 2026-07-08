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
  cor(d$x1, d$x2)
}

analyze_block_4 <- function(d) {
  table(d$x3)
}

analyze_block_5 <- function(d) {
  mean(d$y)
}

analyze_block_6 <- function(d) {
  sd(d$y)
}

analyze_block_7 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_8 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_10 <- function(d) {
  hist(d$x1)
}

analyze_block_11 <- function(d) {
  hist(d$x2)
}

analyze_block_12 <- function(d) {
  hist(d$x3)
}

analyze_block_13 <- function(d) {
  hist(d$y)
}

analyze_block_14 <- function(d) {
  boxplot(d$x1)
}

analyze_block_15 <- function(d) {
  boxplot(d$x2)
}

analyze_block_16 <- function(d) {
  boxplot(d$x3)
}

analyze_block_17 <- function(d) {
  boxplot(d$y)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)
}

analyze_block_23 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_24 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_25 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 26]
  summary(z)
}

analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 27]
  cnt
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  summary(m)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 33]
  summary(m)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  summary(m)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  summary(m)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)
}

analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 37]
  cnt
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  summary(m)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 47]
  cnt
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  summary(m)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_52 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 52]
  cnt
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 53]
  summary(m)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- run analyses ----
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
results$block41 <- analyze_block_41(d)
results$block42 <- analyze_block_42(d)
results$block43 <- analyze_block_43(d)
results$block44 <- analyze_block_44(d)
results$block45 <- analyze_block_45(d)
results$block46 <- analyze_block_46(d)
results$block47 <- analyze_block_47(d)
results$block48 <- analyze_block_48(d)
results$block49 <- analyze_block_49(d)
results$block50 <- analyze_block_50(d)
results$block51 <- analyze_block_51(d)
results$block52 <- analyze_block_52(d)
results$block53 <- analyze_block_53(d)
results$block54 <- analyze_block_54(d)
results$block55 <- analyze_block_55(d)

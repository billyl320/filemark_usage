# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  d <- data.frame(y = y, x1 = x1, x2 = x2, x3 = x3)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(d))
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  return(summary(m))
}

analyze_block_3 <- function(d) {
  return(cor(d[, c("x1", "x2", "y")]))
}

analyze_block_4 <- function(d) {
  return(table(is.na(d$x3)))
}

analyze_block_5 <- function(d) {
  return(mean(d$y))
}

analyze_block_6 <- function(d) {
  return(sd(d$y))
}

analyze_block_7 <- function(d) {
  return(range(d$x1))
}

analyze_block_8 <- function(d) {
  return(quantile(d$x2))
}

analyze_block_9 <- function(d) {
  return(hist(d$x3, breaks = 10))
}

analyze_block_10 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_11 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_12 <- function(d) {
  return(pairs(d[, c("x1", "x2", "y")]))
}

analyze_block_13 <- function(d) {
  return(boxplot(d$y ~ d$x1))
}

analyze_block_14 <- function(d) {
  return(boxplot(d$y ~ d$x2))
}

analyze_block_15 <- function(d) {
  return(lm(y ~ x1, data = d))
}

analyze_block_16 <- function(d) {
  return(lm(y ~ x2, data = d))
}

analyze_block_17 <- function(d) {
  return(lm(y ~ x1 + x2, data = d))
}

analyze_block_18 <- function(d) {
  return(lm(y ~ x1 * x2, data = d))
}

analyze_block_19 <- function(d) {
  return(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_20 <- function(d) {
  return(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_21 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_22 <- function(d) {
  return(anova(lm(y ~ x1 + x2, data = d)))
}

analyze_block_23 <- function(d) {
  return(plot(lm(y ~ x1 + x2, data = d)))
}

analyze_block_24 <- function(d) {
  return(confint(lm(y ~ x1 + x2, data = d)))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_26 <- function(d) {
  return(sum(is.na(d$x3)))
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

analyze_block_28 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 30]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_31 <- function(d) {
  return(sum(d$x1 > 1))
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$coefficients)
}

analyze_block_33 <- function(d) {
  return(mean(d$y, na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  return(sd(d$y, na.rm = TRUE))
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 35]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_36 <- function(d) {
  return(sum(d$x2 > 0))
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(predict(m, newdata = d))
}

analyze_block_38 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_39 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 40]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_41 <- function(d) {
  return(sum(d$y > 0))
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(residuals(m))
}

analyze_block_43 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_44 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 45]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_46 <- function(d) {
  return(sum(d$x1 < -1))
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(plot(m))
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

analyze_block_49 <- function(d) {
  return(table(d$x1 > 0))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

# ---- main ----

set.seed(123)
d <- make_data()

# ---- analysis ----

res1 <- analyze_block_1(d)
res2 <- analyze_block_2(d)
res3 <- analyze_block_3(d)
res4 <- analyze_block_4(d)
res5 <- analyze_block_5(d)
res6 <- analyze_block_6(d)
res7 <- analyze_block_7(d)
res8 <- analyze_block_8(d)
res9 <- analyze_block_9(d)
res10 <- analyze_block_10(d)
res11 <- analyze_block_11(d)
res12 <- analyze_block_12(d)
res13 <- analyze_block_13(d)
res14 <- analyze_block_14(d)
res15 <- analyze_block_15(d)
res16 <- analyze_block_16(d)
res17 <- analyze_block_17(d)
res18 <- analyze_block_18(d)
res19 <- analyze_block_19(d)
res20 <- analyze_block_20(d)
res21 <- analyze_block_21(d)
res22 <- analyze_block_22(d)
res23 <- analyze_block_23(d)
res24 <- analyze_block_24(d)
res25 <- analyze_block_25(d)
res26 <- analyze_block_26(d)
res27 <- analyze_block_27(d)
res28 <- analyze_block_28(d)
res29 <- analyze_block_29(d)
res30 <- analyze_block_30(d)
res31 <- analyze_block_31(d)
res32 <- analyze_block_32(d)
res33 <- analyze_block_33(d)
res34 <- analyze_block_34(d)
res35 <- analyze_block_35(d)
res36 <- analyze_block_36(d)
res37 <- analyze_block_37(d)
res38 <- analyze_block_38(d)
res39 <- analyze_block_39(d)
res40 <- analyze_block_40(d)
res41 <- analyze_block_41(d)
res42 <- analyze_block_42(d)
res43 <- analyze_block_43(d)
res44 <- analyze_block_44(d)
res45 <- analyze_block_45(d)
res46 <- analyze_block_46(d)
res47 <- analyze_block_47(d)
res48 <- analyze_block_48(d)
res49 <- analyze_block_49(d)
res50 <- analyze_block_50(d)

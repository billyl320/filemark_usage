# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA  # Introduce missing values
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n)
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
  return(cor(d$x1, d$x2))
}

analyze_block_4 <- function(d) {
  return(mean(d$y))
}

analyze_block_5 <- function(d) {
  return(sd(d$y))
}

analyze_block_6 <- function(d) {
  return(hist(d$y))
}

analyze_block_7 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_8 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_9 <- function(d) {
  return(qqnorm(d$y))
}

analyze_block_10 <- function(d) {
  return(qqline(d$y))
}

analyze_block_11 <- function(d) {
  return(boxplot(d$y))
}

analyze_block_12 <- function(d) {
  return(summary(d$x3))
}

analyze_block_13 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_14 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_15 <- function(d) {
  return(hist(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  return(plot(d$x1, d$x3))
}

analyze_block_17 <- function(d) {
  return(plot(d$x2, d$x3))
}

analyze_block_18 <- function(d) {
  return(cor(d$x1, d$x3, use = "complete.obs"))
}

analyze_block_19 <- function(d) {
  return(cor(d$x2, d$x3, use = "complete.obs"))
}

analyze_block_20 <- function(d) {
  return(lm(y ~ x1, data = d))
}

analyze_block_21 <- function(d) {
  return(lm(y ~ x2, data = d))
}

analyze_block_22 <- function(d) {
  return(lm(y ~ x1 + x2, data = d))
}

analyze_block_23 <- function(d) {
  return(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_24 <- function(d) {
  return(anova(lm(y ~ x1 + x2 + x3, data = d)))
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
  return(lm(y ~ x1 + x2, data = d))
}

analyze_block_28 <- function(d) {
  return(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_29 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_30 <- function(d) {
  return(plot(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_31 <- function(d) {
  return(residuals(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_32 <- function(d) {
  return(hist(residuals(lm(y ~ x1 + x2 + x3, data = d))))
}

analyze_block_33 <- function(d) {
  return(qqnorm(residuals(lm(y ~ x1 + x2 + x3, data = d))))
}

analyze_block_34 <- function(d) {
  return(qqline(residuals(lm(y ~ x1 + x2 + x3, data = d))))
}

analyze_block_35 <- function(d) {
  return(plot(fitted(lm(y ~ x1 + x2 + x3, data = d)), residuals(lm(y ~ x1 + x2 + x3, data = d))))
}

analyze_block_36 <- function(d) {
  return(d$x1[is.na(d$x3)])
}

analyze_block_37 <- function(d) {
  return(d$x2[is.na(d$x3)])
}

analyze_block_38 <- function(d) {
  return(mean(d$y[is.na(d$x3)]))
}

analyze_block_39 <- function(d) {
  return(sd(d$y[is.na(d$x3)]))
}

analyze_block_40 <- function(d) {
  return(lm(y ~ x1 + x2, data = d[!is.na(d$x3), ]))
}

analyze_block_41 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[!is.na(d$x3), ])))
}

analyze_block_42 <- function(d) {
  return(lm(y ~ x1 + x2 + x3, data = d[!is.na(d$x3), ]))
}

analyze_block_43 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d[!is.na(d$x3), ])))
}

analyze_block_44 <- function(d) {
  return(plot(lm(y ~ x1 + x2 + x3, data = d[!is.na(d$x3), ])))
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 55]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_46 <- function(d) {
  return(cor(d$x1, d$y))
}

analyze_block_47 <- function(d) {
  return(cor(d$x2, d$y))
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

analyze_block_49 <- function(d) {
  return(tapply(d$y, d$x1, mean))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- run analyses ----
results <- list()
results[[1]] <- analyze_block_1(d)
results[[2]] <- analyze_block_2(d)
results[[3]] <- analyze_block_3(d)
results[[4]] <- analyze_block_4(d)
results[[5]] <- analyze_block_5(d)
results[[6]] <- analyze_block_6(d)
results[[7]] <- analyze_block_7(d)
results[[8]] <- analyze_block_8(d)
results[[9]] <- analyze_block_9(d)
results[[10]] <- analyze_block_10(d)
results[[11]] <- analyze_block_11(d)
results[[12]] <- analyze_block_12(d)
results[[13]] <- analyze_block_13(d)
results[[14]] <- analyze_block_14(d)
results[[15]] <- analyze_block_15(d)
results[[16]] <- analyze_block_16(d)
results[[17]] <- analyze_block_17(d)
results[[18]] <- analyze_block_18(d)
results[[19]] <- analyze_block_19(d)
results[[20]] <- analyze_block_20(d)
results[[21]] <- analyze_block_21(d)
results[[22]] <- analyze_block_22(d)
results[[23]] <- analyze_block_23(d)
results[[24]] <- analyze_block_24(d)
results[[25]] <- analyze_block_25(d)
results[[26]] <- analyze_block_26(d)
results[[27]] <- analyze_block_27(d)
results[[28]] <- analyze_block_28(d)
results[[29]] <- analyze_block_29(d)
results[[30]] <- analyze_block_30(d)
results[[31]] <- analyze_block_31(d)
results[[32]] <- analyze_block_32(d)
results[[33]] <- analyze_block_33(d)
results[[34]] <- analyze_block_34(d)
results[[35]] <- analyze_block_35(d)
results[[36]] <- analyze_block_36(d)
results[[37]] <- analyze_block_37(d)
results[[38]] <- analyze_block_38(d)
results[[39]] <- analyze_block_39(d)
results[[40]] <- analyze_block_40(d)
results[[41]] <- analyze_block_41(d)
results[[42]] <- analyze_block_42(d)
results[[43]] <- analyze_block_43(d)
results[[44]] <- analyze_block_44(d)
results[[45]] <- analyze_block_45(d)
results[[46]] <- analyze_block_46(d)
results[[47]] <- analyze_block_47(d)
results[[48]] <- analyze_block_48(d)
results[[49]] <- analyze_block_49(d)
results[[50]] <- analyze_block_50(d)

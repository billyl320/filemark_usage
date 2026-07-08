# ---- make_data.R ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:3], n, replace = TRUE)
  d <- data.frame(x1, x2, y, g)
  return(d)
}

# ---- analyze.R ----

# ---- block functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  return(summary(m))
}

analyze_block_2 <- function(d) {
  return(cor(d$x1, d$x2))
}

analyze_block_3 <- function(d) {
  return(mean(d$y))
}

analyze_block_4 <- function(d) {
  return(sd(d$y))
}

analyze_block_5 <- function(d) {
  return(range(d$y))
}

analyze_block_6 <- function(d) {
  return(table(d$g))
}

analyze_block_7 <- function(d) {
  return(mean(d$x1, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  return(sd(d$x1, na.rm = TRUE))
}

analyze_block_9 <- function(d) {
  return(range(d$x1, na.rm = TRUE))
}

analyze_block_10 <- function(d) {
  return(mean(d$x2, na.rm = TRUE))
}

analyze_block_11 <- function(d) {
  return(sd(d$x2, na.rm = TRUE))
}

analyze_block_12 <- function(d) {
  return(range(d$x2, na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 13]
  return(coef(m))
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 14]
  return(residuals(m))
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 15]
  return(predict(m, newdata = d))
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 16]
  return(anova(m))
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 17]
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 18]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 19]
  sd_z <- sd(z)
  mn_z <- mean(z)
  return(list(sd_z = sd_z, mn_z = mn_z))
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 20]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 21]
  preds <- predict(m, newdata = d)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 22]
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 23]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 24]
  sd_z <- sd(z)
  mn_z <- mean(z)
  return(list(sd_z = sd_z, mn_z = mn_z))
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 25]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 26]
  preds <- predict(m, newdata = d)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 27]
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 28]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 29]
  sd_z <- sd(z)
  mn_z <- mean(z)
  return(list(sd_z = sd_z, mn_z = mn_z))
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 30]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 31]
  preds <- predict(m, newdata = d)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 32]
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 33]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 34]
  sd_z <- sd(z)
  mn_z <- mean(z)
  return(list(sd_z = sd_z, mn_z = mn_z))
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 35]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 36]
  preds <- predict(m, newdata = d)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 37]
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 38]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 39]
  sd_z <- sd(z)
  mn_z <- mean(z)
  return(list(sd_z = sd_z, mn_z = mn_z))
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 40]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# ---- driver.R ----

# Load data
d <- make_data()

# Analyze data
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
print(res_29)
print(res_30)
print(res_31)
print(res_32)
print(res_33)
print(res_34)
print(res_35)
print(res_36)
print(res_37)
print(res_38)
print(res_39)
print(res_40)

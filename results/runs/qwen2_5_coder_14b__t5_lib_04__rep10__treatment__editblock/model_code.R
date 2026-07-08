# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  data.frame(x1 = x1, x2 = x2, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_2 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_3 <- function(d) {
  var_x1 <- var(d$x1)
  list(var_x1 = var_x1)
}

analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_5 <- function(d) {
  cov_xy <- cov(d$x1, d$y)
  list(cov_xy = cov_xy)
}

analyze_block_6 <- function(d) {
  summary_x1 <- summary(d$x1)
  list(summary_x1 = summary_x1)
}

analyze_block_7 <- function(d) {
  hist_x1 <- hist(d$x1, plot = FALSE)
  list(hist_x1 = hist_x1)
}

analyze_block_8 <- function(d) {
  boxplot_x1 <- boxplot(d$x1, plot = FALSE)
  list(boxplot_x1 = boxplot_x1)
}

analyze_block_9 <- function(d) {
  density_x1 <- density(d$x1)
  list(density_x1 = density_x1)
}

analyze_block_10 <- function(d) {
  qqnorm_x1 <- qqnorm(d$x1, plot.it = FALSE)
  list(qqnorm_x1 = qqnorm_x1)
}

analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  list(z = z)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 12]
  summary(m)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 13]
  list(coefficients = coef(m))
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 14]
  list(residuals = residuals(m))
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 15]
  list(fitted_values = fitted(m))
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 16]
  list(r_squared = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 17]
  list(cnt = cnt)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r_squared <- summary(m)$r.squared
  list(rmse = rmse, r_squared = r_squared)
}

analyze_block_19 <- function(d) {
  mu_x3 <- mean(d$x1)
  sd_x3 <- sd(d$x1)
  var_x3 <- var(d$x1)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3, var_x3 = var_x3)
}

analyze_block_20 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_21 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 21]
  list(z = z)
}

analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 22]
  list(cnt = cnt)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r_squared <- summary(m)$r.squared
  list(rmse = rmse, r_squared = r_squared)
}

analyze_block_24 <- function(d) {
  mu_x3 <- mean(d$x1)
  sd_x3 <- sd(d$x1)
  var_x3 <- var(d$x1)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3, var_x3 = var_x3)
}

analyze_block_25 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 26]
  list(z = z)
}

analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 27]
  list(cnt = cnt)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r_squared <- summary(m)$r.squared
  list(rmse = rmse, r_squared = r_squared)
}

analyze_block_29 <- function(d) {
  mu_x3 <- mean(d$x1)
  sd_x3 <- sd(d$x1)
  var_x3 <- var(d$x1)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3, var_x3 = var_x3)
}

analyze_block_30 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 31]
  list(z = z)
}

analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 32]
  list(cnt = cnt)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r_squared <- summary(m)$r.squared
  list(rmse = rmse, r_squared = r_squared)
}

analyze_block_34 <- function(d) {
  mu_x3 <- mean(d$x1)
  sd_x3 <- sd(d$x1)
  var_x3 <- var(d$x1)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3, var_x3 = var_x3)
}

analyze_block_35 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 36]
  list(z = z)
}

analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 37]
  list(cnt = cnt)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r_squared <- summary(m)$r.squared
  list(rmse = rmse, r_squared = r_squared)
}

analyze_block_39 <- function(d) {
  mu_x3 <- mean(d$x1)
  sd_x3 <- sd(d$x1)
  var_x3 <- var(d$x1)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3, var_x3 = var_x3)
}

analyze_block_40 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_41 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 41]
  list(z = z)
}

analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 42]
  list(cnt = cnt)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r_squared <- summary(m)$r.squared
  list(rmse = rmse, r_squared = r_squared)
}

analyze_block_44 <- function(d) {
  mu_x3 <- mean(d$x1)
  sd_x3 <- sd(d$x1)
  var_x3 <- var(d$x1)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3, var_x3 = var_x3)
}

analyze_block_45 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- main analysis ----

d <- make_data()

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

# ---- output results ----

list(
  res1 = res1,
  res2 = res2,
  res3 = res3,
  res4 = res4,
  res5 = res5,
  res6 = res6,
  res7 = res7,
  res8 = res8,
  res9 = res9,
  res10 = res10,
  res11 = res11,
  res12 = res12,
  res13 = res13,
  res14 = res14,
  res15 = res15,
  res16 = res16,
  res17 = res17,
  res18 = res18,
  res19 = res19,
  res20 = res20,
  res21 = res21,
  res22 = res22,
  res23 = res23,
  res24 = res24,
  res25 = res25,
  res26 = res26,
  res27 = res27,
  res28 = res28,
  res29 = res29,
  res30 = res30,
  res31 = res31,
  res32 = res32,
  res33 = res33,
  res34 = res34,
  res35 = res35,
  res36 = res36,
  res37 = res37,
  res38 = res38,
  res39 = res39,
  res40 = res40,
  res41 = res41,
  res42 = res42,
  res43 = res43,
  res44 = res44,
  res45 = res45
)

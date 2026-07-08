# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$r.squared
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1, data = d)
  coef(m)[2]
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x2, data = d)
  coef(m)[2]
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x3, data = d)
  coef(m)[2]
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)[2]
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  coef(m)[2]
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  coef(m)[2]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  coef(m)[2]
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  coef(m)[3]
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  coef(m)[4]
}

analyze_block_16 <- function(d) {
  sd(d$x1)
}

analyze_block_17 <- function(d) {
  sd(d$x2)
}

analyze_block_18 <- function(d) {
  sd(d$x3)
}

analyze_block_19 <- function(d) {
  sd(d$y)
}

analyze_block_20 <- function(d) {
  mean(d$x1)
}

analyze_block_21 <- function(d) {
  mean(d$x2)
}

analyze_block_22 <- function(d) {
  mean(d$x3)
}

analyze_block_23 <- function(d) {
  mean(d$y)
}

analyze_block_24 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_25 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  mean(z)
}

analyze_block_27 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  mean(z)
}

analyze_block_28 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  mean(z)
}

analyze_block_29 <- function(d) {
  z <- (d$y - mean(d$y)) / sd(d$y)
  mean(z)
}

analyze_block_30 <- function(d) {
  sum(d$x1 > 0)
}

analyze_block_31 <- function(d) {
  sum(d$x2 < 0)
}

analyze_block_32 <- function(d) {
  sum(d$x3 > 1)
}

analyze_block_33 <- function(d) {
  sum(d$y < 1)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$sigma
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$sigma
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$sigma
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1, data = d)
  anova(m)$"F value"
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)$"F value"
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)$"F value"
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$adj.r.squared
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$adj.r.squared
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1, data = d)
  length(residuals(m))
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  length(residuals(m))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  length(residuals(m))
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1, data = d)
  predict(m, newdata = data.frame(x1 = 1))
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1, data = d)
  confint(m)[2,1]
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  quantile(z, 0.95)
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[1,1]
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1,1]
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[1,1]
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2,2]
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2,2]
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2,2]
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3,2]
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4,2]
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  plot(m$fitted.values, m$residuals)
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  hist(residuals(m))
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- run analyses ----
r2_1 <- analyze_block_1(d)
r2_2 <- analyze_block_2(d)
r2_3 <- analyze_block_3(d)
cor_1 <- analyze_block_4(d)
cor_2 <- analyze_block_5(d)
cor_3 <- analyze_block_6(d)
coef_1 <- analyze_block_7(d)
coef_2 <- analyze_block_8(d)
coef_3 <- analyze_block_9(d)
coef_4 <- analyze_block_10(d)
coef_5 <- analyze_block_11(d)
coef_6 <- analyze_block_12(d)
coef_7 <- analyze_block_13(d)
coef_8 <- analyze_block_14(d)
coef_9 <- analyze_block_15(d)
sd_1 <- analyze_block_16(d)
sd_2 <- analyze_block_17(d)
sd_3 <- analyze_block_18(d)
sd_4 <- analyze_block_19(d)
mean_1 <- analyze_block_20(d)
mean_2 <- analyze_block_21(d)
mean_3 <- analyze_block_22(d)
mean_4 <- analyze_block_23(d)
q25_1 <- analyze_block_24(d)
q75_2 <- analyze_block_25(d)
mean_z1 <- analyze_block_26(d)
mean_z2 <- analyze_block_27(d)
mean_z3 <- analyze_block_28(d)
mean_zy <- analyze_block_29(d)
sum_x1_pos <- analyze_block_30(d)
sum_x2_neg <- analyze_block_31(d)
sum_x3_gt1 <- analyze_block_32(d)
sum_y_lt1 <- analyze_block_33(d)
sigma_1 <- analyze_block_34(d)
sigma_2 <- analyze_block_35(d)
sigma_3 <- analyze_block_36(d)
f_val_1 <- analyze_block_37(d)
f_val_2 <- analyze_block_38(d)
f_val_3 <- analyze_block_39(d)
adj_r2_1 <- analyze_block_40(d)
adj_r2_2 <- analyze_block_41(d)
adj_r2_3 <- analyze_block_42(d)
res_len_1 <- analyze_block_43(d)
res_len_2 <- analyze_block_44(d)
res_len_3 <- analyze_block_45(d)
pred_1 <- analyze_block_46(d)
pred_2 <- analyze_block_47(d)
pred_3 <- analyze_block_48(d)
conf_int_1 <- analyze_block_49(d)
quantile_z1 <- analyze_block_50(d)
coef_1_1 <- analyze_block_51(d)
coef_1_2 <- analyze_block_52(d)
coef_1_3 <- analyze_block_53(d)
se_1_1 <- analyze_block_54(d)
se_1_2 <- analyze_block_55(d)
se_1_3 <- analyze_block_56(d)
se_2_1 <- analyze_block_57(d)
se_2_2 <- analyze_block_58(d)
plot_1 <- analyze_block_59(d)
hist_1 <- analyze_block_60(d)


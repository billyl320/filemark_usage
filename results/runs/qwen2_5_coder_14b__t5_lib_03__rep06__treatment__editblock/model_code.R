# ---- seed.R ----

# Function to generate data
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE),
    x3 = rnorm(n, mean = 0, sd = 1)
  )
  # Introduce some NA values in x3
  d$x3[sample(1:n, size = 10)] <- NA
  return(d)
}

# Analysis functions for each block
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  return(list(mu_x1 = mu_x1, sd_x1 = sd_x1))
}

analyze_block_2 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  return(list(mu_x2 = mu_x2, sd_x2 = sd_x2))
}

analyze_block_3 <- function(d) {
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  return(list(mu_y = mu_y, sd_y = sd_y))
}

analyze_block_4 <- function(d) {
  table_g <- table(d$g)
  return(list(table_g = table_g))
}

analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_6 <- function(d) {
  corr_xy <- cor(d$x1, d$y)
  return(list(corr_xy = corr_xy))
}

analyze_block_7 <- function(d) {
  corr_x2y <- cor(d$x2, d$y)
  return(list(corr_x2y = corr_x2y))
}

analyze_block_8 <- function(d) {
  lm_yx1 <- lm(y ~ x1, data = d)
  summary(lm_yx1)
  return(list(coefficients = coef(lm_yx1)))
}

analyze_block_9 <- function(d) {
  lm_yx2 <- lm(y ~ x2, data = d)
  summary(lm_yx2)
  return(list(coefficients = coef(lm_yx2)))
}

analyze_block_10 <- function(d) {
  lm_yx1x2 <- lm(y ~ x1 + x2, data = d)
  summary(lm_yx1x2)
  return(list(coefficients = coef(lm_yx1x2)))
}

analyze_block_11 <- function(d) {
  lm_yg <- lm(y ~ g, data = d)
  summary(lm_yg)
  return(list(coefficients = coef(lm_yg)))
}

analyze_block_12 <- function(d) {
  lm_ygx1 <- lm(y ~ g + x1, data = d)
  summary(lm_ygx1)
  return(list(coefficients = coef(lm_ygx1)))
}

analyze_block_13 <- function(d) {
  lm_ygx2 <- lm(y ~ g + x2, data = d)
  summary(lm_ygx2)
  return(list(coefficients = coef(lm_ygx2)))
}

analyze_block_14 <- function(d) {
  lm_ygx1x2 <- lm(y ~ g + x1 + x2, data = d)
  summary(lm_ygx1x2)
  return(list(coefficients = coef(lm_ygx1x2)))
}

analyze_block_15 <- function(d) {
  z_x1 <- scale(d$x1)
  return(list(z_x1 = z_x1))
}

analyze_block_16 <- function(d) {
  z_x2 <- scale(d$x2)
  return(list(z_x2 = z_x2))
}

analyze_block_17 <- function(d) {
  z_y <- scale(d$y)
  return(list(z_y = z_y))
}

analyze_block_18 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  return(list(cnt_x1_gt1 = cnt_x1_gt1, prop_x1_gt1 = prop_x1_gt1))
}

analyze_block_19 <- function(d) {
  lm_yx3 <- lm(y ~ x3, data = d)
  summary(lm_yx3)
  return(list(coefficients = coef(lm_yx3)))
}

analyze_block_20 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_21 <- function(d) {
  gm_yg <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_yg = gm_yg, counts_g = counts_g))
}

analyze_block_22 <- function(d) {
  z_x1 <- scale(d$x1)
  return(list(z_x1 = z_x1))
}

analyze_block_23 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  return(list(cnt_x1_gt1 = cnt_x1_gt1, prop_x1_gt1 = prop_x1_gt1))
}

analyze_block_24 <- function(d) {
  lm_yx3 <- lm(y ~ x3, data = d)
  summary(lm_yx3)
  return(list(coefficients = coef(lm_yx3)))
}

analyze_block_25 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_26 <- function(d) {
  gm_yg <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_yg = gm_yg, counts_g = counts_g))
}

analyze_block_27 <- function(d) {
  z_x1 <- scale(d$x1)
  return(list(z_x1 = z_x1))
}

analyze_block_28 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  return(list(cnt_x1_gt1 = cnt_x1_gt1, prop_x1_gt1 = prop_x1_gt1))
}

analyze_block_29 <- function(d) {
  lm_yx3 <- lm(y ~ x3, data = d)
  summary(lm_yx3)
  return(list(coefficients = coef(lm_yx3)))
}

analyze_block_30 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_31 <- function(d) {
  gm_yg <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_yg = gm_yg, counts_g = counts_g))
}

analyze_block_32 <- function(d) {
  z_x1 <- scale(d$x1)
  return(list(z_x1 = z_x1))
}

analyze_block_33 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  return(list(cnt_x1_gt1 = cnt_x1_gt1, prop_x1_gt1 = prop_x1_gt1))
}

analyze_block_34 <- function(d) {
  lm_yx3 <- lm(y ~ x3, data = d)
  summary(lm_yx3)
  return(list(coefficients = coef(lm_yx3)))
}

analyze_block_35 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_36 <- function(d) {
  gm_yg <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_yg = gm_yg, counts_g = counts_g))
}

analyze_block_37 <- function(d) {
  z_x1 <- scale(d$x1)
  return(list(z_x1 = z_x1))
}

analyze_block_38 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  return(list(cnt_x1_gt1 = cnt_x1_gt1, prop_x1_gt1 = prop_x1_gt1))
}

analyze_block_39 <- function(d) {
  lm_yx3 <- lm(y ~ x3, data = d)
  summary(lm_yx3)
  return(list(coefficients = coef(lm_yx3)))
}

analyze_block_40 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

# Driver code
d <- make_data()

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

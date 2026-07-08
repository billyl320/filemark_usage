# ---- data generation ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n, min = 0, max = 1)
  x3 <- sample(c(NA, rnorm(n)), size = n, replace = TRUE)  # Introduce NA values in x3
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  mu <- mean(d$x1)
  sd <- sd(d$x1)
  list(mu = mu, sd = sd)
}

analyze_block_2 <- function(d) {
  median <- median(d$x2)
  IQR <- IQR(d$x2)
  list(median = median, IQR = IQR)
}

analyze_block_3 <- function(d) {
  range <- range(d$y)
  list(range = range)
}

analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_6 <- function(d) {
  quantiles <- quantile(d$y, probs = c(0.25, 0.75))
  list(quantiles = quantiles)
}

analyze_block_7 <- function(d) {
  skewness <- e1071::skewness(d$x1)
  kurtosis <- e1071::kurtosis(d$x1)
  list(skewness = skewness, kurtosis = kurtosis)
}

analyze_block_8 <- function(d) {
  var_x2 <- var(d$x2)
  list(var_x2 = var_x2)
}

analyze_block_9 <- function(d) {
  mad_y <- mad(d$y)
  list(mad_y = mad_y)
}

analyze_block_10 <- function(d) {
  cv_x3 <- sd(d$x3, na.rm = TRUE) / mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  list(cv_x3 = cv_x3)
}

analyze_block_11 <- function(d) {
  trimmed_mean_y <- mean(d$y, trim = 0.1)
  list(trimmed_mean_y = trimmed_mean_y)
}

analyze_block_12 <- function(d) {
  winsorized_y <- Hmisc::winsorize(d$y, limits = c(0.1, 0.9))
  list(winsorized_y = winsorized_y)
}

analyze_block_13 <- function(d) {
  trimmed_var_x1 <- var(d$x1, trim = 0.25)
  list(trimmed_var_x1 = trimmed_var_x1)
}

analyze_block_14 <- function(d) {
  cv_x2 <- sd(d$x2) / mean(d$x2)
  list(cv_x2 = cv_x2)
}

analyze_block_15 <- function(d) {
  se_y <- sd(d$y) / sqrt(length(d$y))
  list(se_y = se_y)
}

analyze_block_16 <- function(d) {
  ci_x3 <- t.test(d$x3, conf.level = 0.95)$conf.int
  list(ci_x3 = ci_x3)
}

analyze_block_17 <- function(d) {
  z_score_y <- (d$y - mean(d$y)) / sd(d$y)
  list(z_score_y = z_score_y)
}

analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Updated threshold
  prop <- cnt / length(d$x1)
  list(cnt = cnt, prop = prop)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_20 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_21 <- function(d) {
  gm_x2 <- exp(mean(log(d$x2 + 1e-9)))  # Adding a small constant to avoid log(0)
  list(gm_x2 = gm_x2)
}

analyze_block_22 <- function(d) {
  z_score_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  list(z_score_x3 = z_score_x3)
}

analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Updated threshold
  prop <- cnt / length(d$x1)
  list(cnt = cnt, prop = prop)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_25 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_26 <- function(d) {
  gm_x2 <- exp(mean(log(d$x2 + 1e-9)))  # Adding a small constant to avoid log(0)
  list(gm_x2 = gm_x2)
}

analyze_block_27 <- function(d) {
  z_score_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  list(z_score_x3 = z_score_x3)
}

analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Updated threshold
  prop <- cnt / length(d$x1)
  list(cnt = cnt, prop = prop)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_30 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_31 <- function(d) {
  gm_x2 <- exp(mean(log(d$x2 + 1e-9)))  # Adding a small constant to avoid log(0)
  list(gm_x2 = gm_x2)
}

analyze_block_32 <- function(d) {
  z_score_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  list(z_score_x3 = z_score_x3)
}

analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Updated threshold
  prop <- cnt / length(d$x1)
  list(cnt = cnt, prop = prop)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_35 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_36 <- function(d) {
  gm_x2 <- exp(mean(log(d$x2 + 1e-9)))  # Adding a small constant to avoid log(0)
  list(gm_x2 = gm_x2)
}

analyze_block_37 <- function(d) {
  z_score_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  list(z_score_x3 = z_score_x3)
}

analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Updated threshold
  prop <- cnt / length(d$x1)
  list(cnt = cnt, prop = prop)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_40 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_41 <- function(d) {
  gm_x2 <- exp(mean(log(d$x2 + 1e-9)))  # Adding a small constant to avoid log(0)
  list(gm_x2 = gm_x2)
}

analyze_block_42 <- function(d) {
  z_score_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  list(z_score_x3 = z_score_x3)
}

analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Updated threshold
  prop <- cnt / length(d$x1)
  list(cnt = cnt, prop = prop)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_45 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_46 <- function(d) {
  gm_x2 <- exp(mean(log(d$x2 + 1e-9)))  # Adding a small constant to avoid log(0)
  list(gm_x2 = gm_x2)
}

analyze_block_47 <- function(d) {
  z_score_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  list(z_score_x3 = z_score_x3)
}

analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Updated threshold
  prop <- cnt / length(d$x1)
  list(cnt = cnt, prop = prop)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_50 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Updated to handle NA values
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

# ---- main execution ----

set.seed(12345)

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
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)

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
print(res_41)
print(res_42)
print(res_43)
print(res_44)
print(res_45)
print(res_46)
print(res_47)
print(res_48)
print(res_49)
print(res_50)

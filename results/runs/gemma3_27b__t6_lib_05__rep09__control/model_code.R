# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 1)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2, breaks = 20)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  hist(d$x3, breaks = 20)
}

analyze_block_14 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_17 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_18 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_20 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_21 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 3]
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 3]
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 3]
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))$coefficients[2, 3]
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))$coefficients[2, 3]
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 3]
}

analyze_block_28 <- function(d) {
  r2 <- summary(lm(y ~ x1 + x2 + x3, data = d))$r.squared
  r2
}

analyze_block_29 <- function(d) {
  plot(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_30 <- function(d) {
  hist(resid(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_31 <- function(d) {
  qqnorm(resid(lm(y ~ x1 + x2 + x3, data = d)))
  qqline(resid(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_32 <- function(d) {
  d$x1_sq <- d$x1^2
  lm(y ~ x1 + x1_sq, data = d)
}

analyze_block_33 <- function(d) {
  d$x2_sq <- d$x2^2
  lm(y ~ x2 + x2_sq, data = d)
}

analyze_block_34 <- function(d) {
  d$x3_sq <- d$x3^2
  lm(y ~ x3 + x3_sq, data = d)
}

analyze_block_35 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  lm(y ~ x1 + x2 + x1_x2, data = d)
}

analyze_block_36 <- function(d) {
  d$x1_x3 <- d$x1 * d$x3
  lm(y ~ x1 + x3 + x1_x3, data = d)
}

analyze_block_37 <- function(d) {
  d$x2_x3 <- d$x2 * d$x3
  lm(y ~ x2 + x3 + x2_x3, data = d)
}

analyze_block_38 <- function(d) {
  d$x1_x2_x3 <- d$x1 * d$x2 * d$x3
  lm(y ~ x1 + x2 + x3 + x1_x2_x3, data = d)
}

analyze_block_39 <- function(d) {
  sd(d$x1)
}

analyze_block_40 <- function(d) {
  sd(d$x2)
}

analyze_block_41 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  lm(y ~ x1_std, data = d)
}

analyze_block_43 <- function(d) {
  d$x2_std <- d$x2 / sd(d$x2)
  lm(y ~ x2_std, data = d)
}

analyze_block_44 <- function(d) {
  d$x3_std <- d$x3 / sd(d$x3, na.rm = TRUE)
  lm(y ~ x3_std, data = d)
}

analyze_block_45 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  lm(y ~ x1_std + x2, data = d)
}

analyze_block_46 <- function(d) {
  d$x2_std <- d$x2 / sd(d$x2)
  lm(y ~ x1 + x2_std, data = d)
}

analyze_block_47 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  lm(y ~ x1_std + x2 + x3, data = d)
}

analyze_block_48 <- function(d) {
  d$x2_std <- d$x2 / sd(d$x2)
  lm(y ~ x1 + x2_std + x3, data = d)
}

analyze_block_49 <- function(d) {
  d$x3_std <- d$x3 / sd(d$x3, na.rm = TRUE)
  lm(y ~ x1 + x2 + x3_std, data = d)
}

analyze_block_50 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  lm(y ~ x1_std + x2 + x3)
  summary(lm(y ~ x1_std + x2 + x3))$coefficients[1,3]
}

analyze_block_51 <- function(d) {
  d$x2_std <- d$x2 / sd(d$x2)
  lm(y ~ x1 + x2_std + x3)
  summary(lm(y ~ x1 + x2_std + x3))$coefficients[2,3]
}

analyze_block_52 <- function(d) {
  d$x3_std <- d$x3 / sd(d$x3, na.rm = TRUE)
  lm(y ~ x1 + x2 + x3_std)
  summary(lm(y ~ x1 + x2 + x3_std))$coefficients[3,3]
}

analyze_block_53 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_54 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_55 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_56 <- function(d) {
  d$x3_filled <- ifelse(is.na(d$x3), mean(d$x3, na.rm = TRUE), d$x3)
  lm(y ~ x1 + x2 + x3_filled, data = d)
}

analyze_block_57 <- function(d) {
  d$x3_filled <- ifelse(is.na(d$x3), median(d$x3, na.rm = TRUE), d$x3)
  lm(y ~ x1 + x2 + x3_filled, data = d)
}

analyze_block_58 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  sum(d$x1 > 1)
}

analyze_block_59 <- function(d) {
  sum(d$x1 > 1) / length(d$x1)
}

analyze_block_60 <- function(d) {
  sum(d$x1 > 1 & d$x2 > 1)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the requested changes to blocks 42, 43, 44, 47, 48, 49, 50, 51, 52
# and 58, 59, 60
analyze_block_42(d)
analyze_block_43(d)
analyze_block_44(d)
analyze_block_47(d)
analyze_block_48(d)
analyze_block_49(d)
analyze_block_50(d)
analyze_block_51(d)
analyze_block_52(d)
analyze_block_58(d)
analyze_block_59(d)
analyze_block_60(d)

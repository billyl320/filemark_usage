# ---- data generation ----
make_data <- function(n = 100) {
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n, min = 0, max = 10),
    g = sample(c("A", "B"), size = n, replace = TRUE)
  )
  d$x3 <- ifelse(d$g == "A", rnorm(n, mean = 5), rnorm(n, mean = 10))
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2 + g, data = d)
  summary(m)$r.squared
}

analyze_block_2 <- function(d) {
  coef(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_3 <- function(d) {
  predict(lm(y ~ x1 + x2 + g, data = d), newdata = data.frame(x1 = 0, x2 = 5, g = "A"))
}

analyze_block_4 <- function(d) {
  residuals(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_5 <- function(d) {
  confint(lm(y ~ x1 + x2 + g, data = d), level = 0.95)
}

analyze_block_6 <- function(d) {
  anova(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_7 <- function(d) {
  vcov(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_8 <- function(d) {
  influence.measures(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_9 <- function(d) {
  cooks.distance(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_10 <- function(d) {
  rstandard(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_11 <- function(d) {
  hatvalues(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_12 <- function(d) {
  df.residual(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_13 <- function(d) {
  df.model(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_14 <- function(d) {
  deviance(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_15 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_16 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_17 <- function(d) {
  min(d$x3, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  max(d$x3, na.rm = TRUE)
}

analyze_block_19 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75), na.rm = TRUE)
}

analyze_block_20 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_21 <- function(d) {
  IQR(d$x3, na.rm = TRUE)
}

analyze_block_22 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  sum(!is.na(d$x3))
}

analyze_block_24 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_25 <- function(d) {
  mean(d$x1 > 1, na.rm = TRUE)
}

analyze_block_26 <- function(d) {
  sd(d$x1[d$x1 > 1], na.rm = TRUE)
}

analyze_block_27 <- function(d) {
  min(d$x1[d$x1 > 1], na.rm = TRUE)
}

analyze_block_28 <- function(d) {
  max(d$x1[d$x1 > 1], na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  quantile(d$x1[d$x1 > 1], probs = c(0.25, 0.5, 0.75), na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  median(d$x1[d$x1 > 1], na.rm = TRUE)
}

analyze_block_31 <- function(d) {
  IQR(d$x1[d$x1 > 1], na.rm = TRUE)
}

analyze_block_32 <- function(d) {
  range(d$x1[d$x1 > 1], na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  sum(!is.na(d$x1[d$x1 > 1]))
}

analyze_block_34 <- function(d) {
  sum(is.na(d$x1[d$x1 > 1]))
}

# ---- driver ----
set.seed(42)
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

# Print results for verification
print(res_15)  # Mean of x3 with na.rm = TRUE
print(res_25)  # Count observations with x1 > 1

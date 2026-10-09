     cnt <- sum(d$x1 > 0)                 # [block 29]
     cnt <- sum(d$x1 > 1)                 # [block 29]
     mu <- mean(d$x3)                     # [block 41]
     mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
     cnt <- sum(d$x1 > 0)                 # [block 44]
     cnt <- sum(d$x1 > 1)                 # [block 44]
     gm <- tapply(d$y, d$g, median)       # [block 47]
     gm <- tapply(d$y, d$g, mean)         # [block 47]
# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n, min = -1, max = 1)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}
analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}
analyze_block_5 <- function(d) {
  list(cor_x2y = cor(d$x2, d$y))
}
analyze_block_6 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"]), mean_gB = mean(d$y[d$g == "B"]))
}
analyze_block_7 <- function(d) {
  list(sd_gA = sd(d$y[d$g == "A"]), sd_gB = sd(d$y[d$g == "B"]))
}
analyze_block_8 <- function(d) {
  list(t_test_result = t.test(y ~ g, data = d)$p.value)
}
analyze_block_9 <- function(d) {
  list(lm_coefficients = coef(lm(y ~ x1 + x2, data = d)))
}
analyze_block_10 <- function(d) {
  list(r_squared = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_11 <- function(d) {
  list(residuals_var = var(residuals(lm(y ~ x1 + x2, data = d))))
}
analyze_block_12 <- function(d) {
  list(mean_x1_gA = mean(d$x1[d$g == "A"]), mean_x1_gB = mean(d$x1[d$g == "B"]))
}
analyze_block_13 <- function(d) {
  list(sd_x1_gA = sd(d$x1[d$g == "A"]), sd_x1_gB = sd(d$x1[d$g == "B"]))
}
analyze_block_14 <- function(d) {
  list(mean_x2_gA = mean(d$x2[d$g == "A"]), mean_x2_gB = mean(d$x2[d$g == "B"]))
}
analyze_block_15 <- function(d) {
  list(sd_x2_gA = sd(d$x2[d$g == "A"]), sd_x2_gB = sd(d$x2[d$g == "B"]))
}
analyze_block_16 <- function(d) {
  list(mean_y_gA = mean(d$y[d$g == "A"]), mean_y_gB = mean(d$y[d$g == "B"]))
}
analyze_block_17 <- function(d) {
  list(sd_y_gA = sd(d$y[d$g == "A"]), sd_y_gB = sd(d$y[d$g == "B"]))
}
analyze_block_18 <- function(d) {
  list(cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_19 <- function(d) {
  list(sum_x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_20 <- function(d) {
  list(lm_result = lm(y ~ x1 + x2, data = d))
}
analyze_block_21 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_22 <- function(d) {
  list(gm_gA = mean(d$y[d$g == "A"]), gm_gB = mean(d$y[d$g == "B"]))
}
analyze_block_23 <- function(d) {
  list(sdz_x1 = sd((d$x1 - mean(d$x1)) / sd(d$x1)))
}
analyze_block_24 <- function(d) {
  list(prop_x1_gt_1 = sum(d$x1 > 1) / nrow(d))
}
analyze_block_25 <- function(d) {
  list(lm_result = lm(y ~ x1 + x2, data = d), rmse = sqrt(mean(residuals(d$lm_result)^2)))
}
analyze_block_26 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_27 <- function(d) {
  list(gm_gA = mean(d$y[d$g == "A"]), gm_gB = mean(d$y[d$g == "B"]))
}
analyze_block_28 <- function(d) {
  list(sdz_x1 = sd((d$x1 - mean(d$x1)) / sd(d$x1)))
}
analyze_block_29 <- function(d) {
  list(sum_x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_30 <- function(d) {
  list(lm_result = lm(y ~ x1 + x2, data = d), rmse = sqrt(mean(residuals(d$lm_result)^2)))
}
analyze_block_31 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_32 <- function(d) {
  list(gm_gA = mean(d$y[d$g == "A"]), gm_gB = mean(d$y[d$g == "B"]))
}
analyze_block_33 <- function(d) {
  list(sdz_x1 = sd((d$x1 - mean(d$x1)) / sd(d$x1)))
}
analyze_block_34 <- function(d) {
  list(prop_x1_gt_1 = sum(d$x1 > 1) / nrow(d))
}
analyze_block_35 <- function(d) {
  list(lm_result = lm(y ~ x1 + x2, data = d), rmse = sqrt(mean(residuals(d$lm_result)^2)))
}
analyze_block_36 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_37 <- function(d) {
  list(gm_gA = mean(d$y[d$g == "A"]), gm_gB = mean(d$y[d$g == "B"]))
}
analyze_block_38 <- function(d) {
  list(sdz_x1 = sd((d$x1 - mean(d$x1)) / sd(d$x1)))
}
analyze_block_39 <- function(d) {
  list(sum_x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_40 <- function(d) {
  list(lm_result = lm(y ~ x1 + x2, data = d), rmse = sqrt(mean(residuals(d$lm_result)^2)))
}
analyze_block_41 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_42 <- function(d) {
  list(gm_gA = mean(d$y[d$g == "A"]), gm_gB = mean(d$y[d$g == "B"]))
}
analyze_block_43 <- function(d) {
  list(sdz_x1 = sd((d$x1 - mean(d$x1)) / sd(d$x1)))
}
analyze_block_44 <- function(d) {
  list(prop_x1_gt_1 = sum(d$x1 > 1) / nrow(d))
}
analyze_block_45 <- function(d) {
  list(lm_result = lm(y ~ x1 + x2, data = d), rmse = sqrt(mean(residuals(d$lm_result)^2)))
}
analyze_block_46 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_47 <- function(d) {
  list(gm_gA = mean(d$y[d$g == "A"]), gm_gB = mean(d$y[d$g == "B"]))
}

# ---- driver code ----
set.seed(123)
d <- make_data()

res_01 <- analyze_block_1(d)
res_02 <- analyze_block_2(d)
res_03 <- analyze_block_3(d)
res_04 <- analyze_block_4(d)
res_05 <- analyze_block_5(d)
res_06 <- analyze_block_6(d)
res_07 <- analyze_block_7(d)
res_08 <- analyze_block_8(d)
res_09 <- analyze_block_9(d)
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

# ---- output results ----
list(
  res_01 = res_01,
  res_02 = res_02,
  res_03 = res_03,
  res_04 = res_04,
  res_05 = res_05,
  res_06 = res_06,
  res_07 = res_07,
  res_08 = res_08,
  res_09 = res_09,
  res_10 = res_10,
  res_11 = res_11,
  res_12 = res_12,
  res_13 = res_13,
  res_14 = res_14,
  res_15 = res_15,
  res_16 = res_16,
  res_17 = res_17,
  res_18 = res_18,
  res_19 = res_19,
  res_20 = res_20,
  res_21 = res_21,
  res_22 = res_22,
  res_23 = res_23,
  res_24 = res_24,
  res_25 = res_25,
  res_26 = res_26,
  res_27 = res_27,
  res_28 = res_28,
  res_29 = res_29,
  res_30 = res_30,
  res_31 = res_31,
  res_32 = res_32,
  res_33 = res_33,
  res_34 = res_34,
  res_35 = res_35,
  res_36 = res_36,
  res_37 = res_37,
  res_38 = res_38,
  res_39 = res_39,
  res_40 = res_40,
  res_41 = res_41,
  res_42 = res_42,
  res_43 = res_43,
  res_44 = res_44,
  res_45 = res_45,
  res_46 = res_46,
  res_47 = res_47
)

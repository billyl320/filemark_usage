# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n, mean = 5, sd = 2),
    x2 = runif(n, min = 0, max = 10),
    y = rpois(n, lambda = 3),
    g = sample(c("A", "B"), size = n, replace = TRUE)
  )
  d$x3 <- ifelse(runif(n) < 0.2, NA, rnorm(n))  # Introduce some NAs in x3
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(range_y = range(d$y))
}

analyze_block_3 <- function(d) {
  list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_5 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_6 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_7 <- function(d) {
  list(sd_y_given_g_A = sd(d$y[d$g == "A"]), sd_y_given_g_B = sd(d$y[d$g == "B"]))
}

analyze_block_8 <- function(d) {
  list(count_x1_greater_than_mean = sum(d$x1 > mean(d$x1)))
}

analyze_block_9 <- function(d) {
  list(count_x2_less_than_median = sum(d$x2 < median(d$x2)))
}

analyze_block_10 <- function(d) {
  list(mean_y_given_g_A_and_x1_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1)]))
}

analyze_block_11 <- function(d) {
  list(sd_y_given_g_B_and_x2_less_than_median = sd(d$y[d$g == "B" & d$x2 < median(d$x2)]))
}

analyze_block_12 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  list(count_x3_na = sum(is.na(d$x3)))
}

analyze_block_14 <- function(d) {
  list(mean_y_given_g_A_and_x3_not_na = mean(d$y[d$g == "A" & !is.na(d$x3)]))
}

analyze_block_15 <- function(d) {
  list(sd_y_given_g_B_and_x3_not_na = sd(d$y[d$g == "B" & !is.na(d$x3)]))
}

analyze_block_16 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_17 <- function(d) {
  list(sd_x1_given_g_A = sd(d$x1[d$g == "A"]), sd_x1_given_g_B = sd(d$x1[d$g == "B"]))
}

analyze_block_18 <- function(d) {
  list(mean_x2_given_g_A = mean(d$x2[d$g == "A"]), mean_x2_given_g_B = mean(d$x2[d$g == "B"]))
}

analyze_block_19 <- function(d) {
  list(sd_x2_given_g_A = sd(d$x2[d$g == "A"]), sd_x2_given_g_B = sd(d$x2[d$g == "B"]))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals_sd = sd(residuals(m)))
}

analyze_block_21 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_22 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_23 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_24 <- function(d) {
  list(count_x1_greater_than_mean = sum(d$x1 > mean(d$x1)))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals_sd = sd(residuals(m)))
}

analyze_block_26 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_27 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_28 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_29 <- function(d) {
  list(count_x1_greater_than_1 = sum(d$x1 > 1))
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals_sd = sd(residuals(m)))
}

analyze_block_31 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_33 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_34 <- function(d) {
  list(count_x1_greater_than_1 = sum(d$x1 > 1))
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals_sd = sd(residuals(m)))
}

analyze_block_36 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_38 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_39 <- function(d) {
  list(count_x1_greater_than_1 = sum(d$x1 > 1))
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals_sd = sd(residuals(m)))
}

analyze_block_41 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_42 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_43 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_44 <- function(d) {
  list(count_x1_greater_than_1 = sum(d$x1 > 1))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals_sd = sd(residuals(m)))
}

analyze_block_46 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_47 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

# ---- driver code ----
set.seed(123)
d <- make_data()

res <- list(
  block_1 = analyze_block_1(d),
  block_2 = analyze_block_2(d),
  block_3 = analyze_block_3(d),
  block_4 = analyze_block_4(d),
  block_5 = analyze_block_5(d),
  block_6 = analyze_block_6(d),
  block_7 = analyze_block_7(d),
  block_8 = analyze_block_8(d),
  block_9 = analyze_block_9(d),
  block_10 = analyze_block_10(d),
  block_11 = analyze_block_11(d),
  block_12 = analyze_block_12(d),
  block_13 = analyze_block_13(d),
  block_14 = analyze_block_14(d),
  block_15 = analyze_block_15(d),
  block_16 = analyze_block_16(d),
  block_17 = analyze_block_17(d),
  block_18 = analyze_block_18(d),
  block_19 = analyze_block_19(d),
  block_20 = analyze_block_20(d),
  block_21 = analyze_block_21(d),
  block_22 = analyze_block_22(d),
  block_23 = analyze_block_23(d),
  block_24 = analyze_block_24(d),
  block_25 = analyze_block_25(d),
  block_26 = analyze_block_26(d),
  block_27 = analyze_block_27(d),
  block_28 = analyze_block_28(d),
  block_29 = analyze_block_29(d),
  block_30 = analyze_block_30(d),
  block_31 = analyze_block_31(d),
  block_32 = analyze_block_32(d),
  block_33 = analyze_block_33(d),
  block_34 = analyze_block_34(d),
  block_35 = analyze_block_35(d),
  block_36 = analyze_block_36(d),
  block_37 = analyze_block_37(d),
  block_38 = analyze_block_38(d),
  block_39 = analyze_block_39(d),
  block_40 = analyze_block_40(d),
  block_41 = analyze_block_41(d),
  block_42 = analyze_block_42(d),
  block_43 = analyze_block_43(d),
  block_44 = analyze_block_44(d),
  block_45 = analyze_block_45(d),
  block_46 = analyze_block_46(d),
  block_47 = analyze_block_47(d)
)

print(res)

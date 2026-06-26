# Analysis library: clinical trial summary
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- runif(n)
    g <- sample(c("A", "B"), n, replace = TRUE)
    y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
    data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    mean_x1 <- mean(d$x1)
    list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
    sd_x2 <- sd(d$x2)
    list(sd_x2 = sd_x2)
}

analyze_block_3 <- function(d) {
    prop_g_A <- mean(d$g == "A")
    list(prop_g_A = prop_g_A)
}

analyze_block_4 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_5 <- function(d) {
    mean_y_given_g_A <- mean(d$y[d$g == "A"])
    list(mean_y_given_g_A = mean_y_given_g_A)
}

analyze_block_6 <- function(d) {
    median_x1 <- median(d$x1)
    list(median_x1 = median_x1)
}

analyze_block_7 <- function(d) {
    sd_y_given_g_B <- sd(d$y[d$g == "B"])
    list(sd_y_given_g_B = sd_y_given_g_B)
}

analyze_block_8 <- function(d) {
    quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.75))
    list(quantile_x2 = quantile_x2)
}

analyze_block_9 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_10 <- function(d) {
    var_g <- table(d$g)
    list(var_g = var_g)
}

analyze_block_11 <- function(d) {
    cov_xy <- cov(d$x1, d$y)
    list(cov_xy = cov_xy)
}

analyze_block_12 <- function(d) {
    skew_x1 <- mean((d$x1 - mean(d$x1))^3)/sd(d$x1)^3
    list(skew_x1 = skew_x1)
}

analyze_block_13 <- function(d) {
    kurt_x2 <- mean((d$x2 - mean(d$x2))^4)/sd(d$x2)^4 - 3
    list(kurt_x2 = kurt_x2)
}

analyze_block_14 <- function(d) {
    mad_y <- median(abs(d$y - median(d$y)))
    list(mad_y = mad_y)
}

analyze_block_15 <- function(d) {
    iqr_x1 <- IQR(d$x1)
    list(iqr_x1 = iqr_x1)
}

analyze_block_16 <- function(d) {
    cv_y_given_g_A <- sd(d$y[d$g == "A"])/mean(d$y[d$g == "A"])
    list(cv_y_given_g_A = cv_y_given_g_A)
}

analyze_block_17 <- function(d) {
    gm_x2 <- exp(mean(log(d$x2 + 1)))
    list(gm_x2 = gm_x2)
}

analyze_block_18 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_19 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_20 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_21 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

analyze_block_22 <- function(d) {
    median_y_given_g_B <- median(d$y[d$g == "B"])
    list(median_y_given_g_B = median_y_given_g_B)
}

analyze_block_23 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_24 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_25 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_26 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

analyze_block_27 <- function(d) {
    mean_y_given_g_A <- mean(d$y[d$g == "A"])
    list(mean_y_given_g_A = mean_y_given_g_A)
}

analyze_block_28 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_29 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_30 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_31 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

analyze_block_32 <- function(d) {
    mean_y_given_g_A <- mean(d$y[d$g == "A"])
    list(mean_y_given_g_A = mean_y_given_g_A)
}

analyze_block_33 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_34 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_35 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_36 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

analyze_block_37 <- function(d) {
    mean_y_given_g_A <- mean(d$y[d$g == "A"])
    list(mean_y_given_g_A = mean_y_given_g_A)
}

analyze_block_38 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_39 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_40 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_41 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

analyze_block_42 <- function(d) {
    mean_y_given_g_A <- mean(d$y[d$g == "A"])
    list(mean_y_given_g_A = mean_y_given_g_A)
}

analyze_block_43 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_44 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_45 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_46 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

analyze_block_47 <- function(d) {
    mean_y_given_g_A <- mean(d$y[d$g == "A"])
    list(mean_y_given_g_A = mean_y_given_g_A)
}

analyze_block_48 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_49 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_50 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_51 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 51]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_52 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 52]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_53 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 53]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_54 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 54]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_55 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 55]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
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
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)

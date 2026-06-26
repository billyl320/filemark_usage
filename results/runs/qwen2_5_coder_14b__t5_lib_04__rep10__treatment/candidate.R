# Analysis library: sales forecasting
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:3], n, replace = TRUE)
    data.frame(x1 = x1, x2 = x2, y = y, g = g)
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
    median_x2 <- median(d$x2)
    list(median_x2 = median_x2)
}

analyze_block_3 <- function(d) {
    sd_y <- sd(d$y)
    list(sd_y = sd_y)
}

analyze_block_4 <- function(d) {
    range_g <- range(d$g)
    list(range_g = range_g)
}

analyze_block_5 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_6 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_7 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_8 <- function(d) {
    prop_y_gt_median <- sum(d$y > median(d$y))/length(d$y)
    list(prop_y_gt_median = prop_y_gt_median)
}

analyze_block_9 <- function(d) {
    m <- lm(y ~ x1, data = d)
    summary(m)
}

analyze_block_10 <- function(d) {
    var_x2 <- var(d$x2)
    list(var_x2 = var_x2)
}

analyze_block_11 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_12 <- function(d) {
    iqr_y <- IQR(d$y)
    list(iqr_y = iqr_y)
}

analyze_block_13 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_14 <- function(d) {
    cv_x1 <- sd(d$x1)/mean(d$x1)
    list(cv_x1 = cv_x1)
}

analyze_block_15 <- function(d) {
    m <- lm(y ~ x1, data = d)
    summary(m)
}

analyze_block_16 <- function(d) {
    skew_x2 <- skewness(d$x2)
    list(skew_x2 = skew_x2)
}

analyze_block_17 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_18 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_19 <- function(d) {
    mean_g <- mean(as.numeric(factor(d$g)))
    list(mean_g = mean_g)
}

analyze_block_20 <- function(d) {
    mean_y_by_g <- tapply(d$y, d$g, mean)
    list(mean_y_by_g = mean_y_by_g)
}

analyze_block_21 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_22 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_23 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_24 <- function(d) {
    sd_g <- sd(as.numeric(factor(d$g)))
    list(sd_g = sd_g)
}

analyze_block_25 <- function(d) {
    median_y_by_g <- tapply(d$y, d$g, median)
    list(median_y_by_g = median_y_by_g)
}

analyze_block_26 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_27 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_28 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_29 <- function(d) {
    range_x2 <- range(d$x2)
    list(range_x2 = range_x2)
}

analyze_block_30 <- function(d) {
    sd_y_by_g <- tapply(d$y, d$g, sd)
    list(sd_y_by_g = sd_y_by_g)
}

analyze_block_31 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_32 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_33 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_34 <- function(d) {
    mean_x2 <- mean(d$x2)
    list(mean_x2 = mean_x2)
}

analyze_block_35 <- function(d) {
    range_y_by_g <- tapply(d$y, d$g, range)
    list(range_y_by_g = range_y_by_g)
}

analyze_block_36 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_37 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_38 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_39 <- function(d) {
    var_g <- var(as.numeric(factor(d$g)))
    list(var_g = var_g)
}

analyze_block_40 <- function(d) {
    iqr_y_by_g <- tapply(d$y, d$g, IQR)
    list(iqr_y_by_g = iqr_y_by_g)
}

analyze_block_41 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_42 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_43 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_44 <- function(d) {
    skew_g <- skewness(as.numeric(factor(d$g)))
    list(skew_g = skew_g)
}

analyze_block_45 <- function(d) {
    cv_y_by_g <- tapply(d$y, d$g, function(x) sd(x)/mean(x))
    list(cv_y_by_g = cv_y_by_g)
}

analyze_block_46 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_47 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_48 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_49 <- function(d) {
    kurt_g <- kurtosis(as.numeric(factor(d$g)))
    list(kurt_g = kurt_g)
}

analyze_block_50 <- function(d) {
    skew_y_by_g <- tapply(d$y, d$g, skewness)
    list(skew_y_by_g = skew_y_by_g)
}

analyze_block_51 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 51]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_52 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 52]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_53 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 53]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_54 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 54]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_55 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 55]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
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

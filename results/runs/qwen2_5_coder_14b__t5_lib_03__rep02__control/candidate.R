# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 500
    x1 <- rnorm(n, mean = 10, sd = 2)
    x2 <- rbinom(n, size = 1, prob = 0.6)
    x3 <- rnorm(n, mean = 5, sd = 3)
    x3[sample(1:n, n/10)] <- NA
    y <- 2 + 3 * x1 - 0.5 * x2 + rnorm(n, mean = 0, sd = 4)
    data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
    list(sd_x1 = sd(d$x1), var_x1 = var(d$x1))
}

analyze_block_3 <- function(d) {
    list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_4 <- function(d) {
    list(mean_x2 = mean(d$x2), prop_x2_0 = sum(d$x2 == 0)/nrow(d))
}

analyze_block_5 <- function(d) {
    list(cor_xy = cor(d$x1, d$y))
}

analyze_block_6 <- function(d) {
    list(quantiles_y = quantile(d$y, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_7 <- function(d) {
    list(range_x3 = range(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, 
        na.rm = TRUE))
}

analyze_block_9 <- function(d) {
    list(prop_missing_x3 = sum(is.na(d$x3))/nrow(d))
}

analyze_block_10 <- function(d) {
    list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0], na.rm = TRUE), 
        mean_y_given_x2_1 = mean(d$y[d$x2 == 1], na.rm = TRUE))
}

analyze_block_11 <- function(d) {
    list(sd_y_given_x2_0 = sd(d$y[d$x2 == 0], na.rm = TRUE), 
        sd_y_given_x2_1 = sd(d$y[d$x2 == 1], na.rm = TRUE))
}

analyze_block_12 <- function(d) {
    list(mean_x3_given_x2_0 = mean(d$x3[d$x2 == 0], na.rm = TRUE), 
        mean_x3_given_x2_1 = mean(d$x3[d$x2 == 1], na.rm = TRUE))
}

analyze_block_13 <- function(d) {
    list(sd_x3_given_x2_0 = sd(d$x3[d$x2 == 0], na.rm = TRUE), 
        sd_x3_given_x2_1 = sd(d$x3[d$x2 == 1], na.rm = TRUE))
}

analyze_block_14 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coef_intercept = coef(m)[1], coef_x1 = coef(m)[2])
}

analyze_block_15 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, 
        na.rm = TRUE))
}

analyze_block_16 <- function(d) {
    list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_17 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_18 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1/nrow(d))
}

analyze_block_19 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m, newdata = d)
    resid <- d$y - preds
    list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, 
        na.rm = TRUE))
}

analyze_block_21 <- function(d) {
    list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_22 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_23 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1/nrow(d))
}

analyze_block_24 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m, newdata = d)
    resid <- d$y - preds
    list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, 
        na.rm = TRUE))
}

analyze_block_26 <- function(d) {
    list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_27 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_28 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1/nrow(d))
}

analyze_block_29 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m, newdata = d)
    resid <- d$y - preds
    list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, 
        na.rm = TRUE))
}

analyze_block_31 <- function(d) {
    list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_32 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_33 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1/nrow(d))
}

analyze_block_34 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m, newdata = d)
    resid <- d$y - preds
    list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, 
        na.rm = TRUE))
}

analyze_block_36 <- function(d) {
    list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_37 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_38 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1/nrow(d))
}

analyze_block_39 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m, newdata = d)
    resid <- d$y - preds
    list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, 
        na.rm = TRUE))
}

analyze_block_41 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 41]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_42 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 42]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_43 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 43]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_44 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_45 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 45]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_46 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 46]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_47 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 47]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_48 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 48]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_49 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_50 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 50]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_51 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 51]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_52 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 52]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_53 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 53]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_54 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 54]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_55 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 55]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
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

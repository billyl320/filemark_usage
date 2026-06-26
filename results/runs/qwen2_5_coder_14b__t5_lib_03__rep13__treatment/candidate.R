# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 500
    d <- data.frame(x1 = rnorm(n), x2 = rnorm(n), y = rnorm(n))
    d$x3 <- rnorm(n)
    d$x3[sample(1:n, n/10)] <- NA
    return(d)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    mu <- mean(d$x1)
    sd_x1 <- sd(d$x1)
    return(list(mu = mu, sd = sd_x1))
}

analyze_block_2 <- function(d) {
    median_y <- median(d$y)
    mad_y <- mad(d$y)
    return(list(median = median_y, mad = mad_y))
}

analyze_block_3 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    return(list(correlation = cor_xy))
}

analyze_block_4 <- function(d) {
    summary_x2 <- summary(d$x2)
    return(list(summary = summary_x2))
}

analyze_block_5 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

analyze_block_6 <- function(d) {
    IQR_y <- IQR(d$y)
    return(list(IQR = IQR_y))
}

analyze_block_7 <- function(d) {
    cv_x1 <- sd(d$x1, na.rm = TRUE)/mean(d$x1, na.rm = TRUE)
    return(list(cv = cv_x1))
}

analyze_block_8 <- function(d) {
    range_y <- range(d$y)
    return(list(range = range_y))
}

analyze_block_9 <- function(d) {
    quantiles_x2 <- quantile(d$x2, c(0.25, 0.75), na.rm = TRUE)
    return(list(quantiles = quantiles_x2))
}

analyze_block_10 <- function(d) {
    skewness_y <- e1071::skewness(d$y, na.rm = TRUE)
    return(list(skewness = skewness_y))
}

analyze_block_11 <- function(d) {
    kurtosis_x1 <- e1071::kurtosis(d$x1, na.rm = TRUE)
    return(list(kurtosis = kurtosis_x1))
}

analyze_block_12 <- function(d) {
    trimmed_mean_y <- mean(d$y, trim = 0.1, na.rm = TRUE)
    return(list(trimmed_mean = trimmed_mean_y))
}

analyze_block_13 <- function(d) {
    mad_x2 <- mad(d$x2, na.rm = TRUE)
    return(list(mad = mad_x2))
}

analyze_block_14 <- function(d) {
    cv_y <- sd(d$y, na.rm = TRUE)/mean(d$y, na.rm = TRUE)
    return(list(cv = cv_y))
}

analyze_block_15 <- function(d) {
    range_x1 <- range(d$x1)
    return(list(range = range_x1))
}

analyze_block_16 <- function(d) {
    quantiles_y <- quantile(d$y, c(0.25, 0.75), na.rm = TRUE)
    return(list(quantiles = quantiles_y))
}

analyze_block_17 <- function(d) {
    z_scores_x2 <- scale(d$x2, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x2))
}

analyze_block_18 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    return(list(count = cnt, proportion = prop))
}

analyze_block_19 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

analyze_block_20 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

analyze_block_21 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

analyze_block_22 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

analyze_block_23 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    return(list(count = cnt, proportion = prop))
}

analyze_block_24 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

analyze_block_25 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

analyze_block_26 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

analyze_block_27 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

analyze_block_28 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    return(list(count = cnt, proportion = prop))
}

analyze_block_29 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

analyze_block_30 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

analyze_block_31 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

analyze_block_32 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

analyze_block_33 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    return(list(count = cnt, proportion = prop))
}

analyze_block_34 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

analyze_block_35 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

analyze_block_36 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

analyze_block_37 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

analyze_block_38 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    return(list(count = cnt, proportion = prop))
}

analyze_block_39 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

analyze_block_40 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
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

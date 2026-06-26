# Analysis library: clinical trial summary
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    d <- data.frame(x1 = rnorm(n), x2 = runif(n, min = 0, max = 1), 
        y = rnorm(n), g = sample(letters[1:3], size = n, replace = TRUE))
    return(d)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_2 <- function(d) {
    list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_3 <- function(d) {
    list(summary_y = summary(d$y))
}

analyze_block_4 <- function(d) {
    list(mean_g_a = mean(d$y[d$g == "a"]))
}

analyze_block_5 <- function(d) {
    list(table_g = table(d$g))
}

analyze_block_6 <- function(d) {
    list(var_x1 = var(d$x1), sd_y = sd(d$y))
}

analyze_block_7 <- function(d) {
    list(min_x2 = min(d$x2), max_y = max(d$y))
}

analyze_block_8 <- function(d) {
    list(range_g = range(table(d$g)))
}

analyze_block_9 <- function(d) {
    list(mean_x1_g_a = mean(d$x1[d$g == "a"]))
}

analyze_block_10 <- function(d) {
    list(sd_x2_g_b = sd(d$x2[d$g == "b"]))
}

analyze_block_11 <- function(d) {
    list(correlation_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_12 <- function(d) {
    list(mean_y_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_13 <- function(d) {
    list(sd_y_g_a = sd(d$y[d$g == "a"]))
}

analyze_block_14 <- function(d) {
    list(min_x1_g_b = min(d$x1[d$g == "b"]))
}

analyze_block_15 <- function(d) {
    list(max_y_g_c = max(d$y[d$g == "c"]))
}

analyze_block_16 <- function(d) {
    list(range_x2_g_a = range(d$x2[d$g == "a"]))
}

analyze_block_17 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_18 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    sd_z <- sd(z)
    mn_z <- mean(z)
    list(sdz = sd_z, mnz = mn_z)
}

analyze_block_19 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_20 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_21 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_22 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_23 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    sd_z <- sd(z)
    mn_z <- mean(z)
    list(sdz = sd_z, mnz = mn_z)
}

analyze_block_24 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_25 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_26 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_27 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_28 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    sd_z <- sd(z)
    mn_z <- mean(z)
    list(sdz = sd_z, mnz = mn_z)
}

analyze_block_29 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_30 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_31 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_32 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_33 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    sd_z <- sd(z)
    mn_z <- mean(z)
    list(sdz = sd_z, mnz = mn_z)
}

analyze_block_34 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_35 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_36 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_37 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_38 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    sd_z <- sd(z)
    mn_z <- mean(z)
    list(sdz = sd_z, mnz = mn_z)
}

analyze_block_39 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_40 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_41 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_42 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_43 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    sd_z <- sd(z)
    mn_z <- mean(z)
    list(sdz = sd_z, mnz = mn_z)
}

analyze_block_44 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_45 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_46 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_47 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_48 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    sd_z <- sd(z)
    mn_z <- mean(z)
    list(sdz = sd_z, mnz = mn_z)
}

analyze_block_49 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt/nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_50 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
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

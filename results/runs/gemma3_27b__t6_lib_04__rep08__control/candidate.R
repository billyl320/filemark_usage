# Analysis library: sales forecasting
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    x3 <- sample(c(0, 1), n, replace = TRUE)
    y <- 2 * x1 + 0.5 * x2 + x3 + rnorm(n, sd = 0.5)
    data.frame(y = y, x1 = x1, x2 = x2, x3 = x3)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    summary(d$y)
}

analyze_block_2 <- function(d) {
    sd(d$y)
}

analyze_block_3 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_5 <- function(d) {
    cor(d$x3, d$y)
}

analyze_block_6 <- function(d) {
    summary(lm(y ~ x1, data = d))
}

analyze_block_7 <- function(d) {
    summary(lm(y ~ x2, data = d))
}

analyze_block_8 <- function(d) {
    summary(lm(y ~ x3, data = d))
}

analyze_block_9 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
    summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_11 <- function(d) {
    summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_12 <- function(d) {
    summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_13 <- function(d) {
    hist(d$x1, main = "Histogram of x1")
}

analyze_block_14 <- function(d) {
    hist(d$x2, main = "Histogram of x2")
}

analyze_block_15 <- function(d) {
    hist(d$x3, main = "Histogram of x3")
}

analyze_block_16 <- function(d) {
    plot(d$x1, d$y, main = "Scatterplot of x1 vs y")
}

analyze_block_17 <- function(d) {
    plot(d$x2, d$y, main = "Scatterplot of x2 vs y")
}

analyze_block_18 <- function(d) {
    plot(d$x3, d$y, main = "Scatterplot of x3 vs y")
}

analyze_block_19 <- function(d) {
    boxplot(y ~ x3, data = d, main = "Boxplot of y by x3")
}

analyze_block_20 <- function(d) {
    mean(d$y[d$x3 == 1]) - mean(d$y[d$x3 == 0])
}

analyze_block_21 <- function(d) {
    sd(d$x1)
}

analyze_block_22 <- function(d) {
    sd(d$x2)
}

analyze_block_23 <- function(d) {
    sd(d$x3)
}

analyze_block_24 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_25 <- function(d) {
    table(d$x3)
}

analyze_block_26 <- function(d) {
    summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_27 <- function(d) {
    summary(lm(y ~ x1 * x3, data = d))
}

analyze_block_28 <- function(d) {
    summary(lm(y ~ x2 * x3, data = d))
}

analyze_block_29 <- function(d) {
    summary(lm(y ~ x1 + x2 + x1 * x2, data = d))
}

analyze_block_30 <- function(d) {
    summary(lm(y ~ x1 + x3 + x1 * x3, data = d))
}

analyze_block_31 <- function(d) {
    summary(lm(y ~ x2 + x3 + x2 * x3, data = d))
}

analyze_block_32 <- function(d) {
    summary(lm(y ~ x1 + x2 + x3 + x1 * x2 + x1 * x3 + x2 * x3, 
        data = d))
}

analyze_block_33 <- function(d) {
    plot(d$x1, d$x2, main = "Scatterplot of x1 vs x2")
}

analyze_block_34 <- function(d) {
    plot(d$x1, d$x3, main = "Scatterplot of x1 vs x3")
}

analyze_block_35 <- function(d) {
    plot(d$x2, d$x3, main = "Scatterplot of x2 vs x3")
}

analyze_block_36 <- function(d) {
    d$x1_sq <- d$x1^2
    summary(lm(y ~ x1_sq, data = d))
}

analyze_block_37 <- function(d) {
    d$x2_sq <- d$x2^2
    summary(lm(y ~ x2_sq, data = d))
}

analyze_block_38 <- function(d) {
    d$x3_sq <- d$x3^2
    summary(lm(y ~ x3_sq, data = d))
}

analyze_block_39 <- function(d) {
    d$x1_cubed <- d$x1^3
    summary(lm(y ~ x1_cubed, data = d))
}

analyze_block_40 <- function(d) {
    d$x2_cubed <- d$x2^3
    summary(lm(y ~ x2_cubed, data = d))
}

analyze_block_41 <- function(d) {
    d$x3_cubed <- d$x3^3
    summary(lm(y ~ x3_cubed, data = d))
}

analyze_block_42 <- function(d) {
    d$x1_x2 <- d$x1 * d$x2
    summary(lm(y ~ x1_x2, data = d))
}

analyze_block_43 <- function(d) {
    d$x1_x3 <- d$x1 * d$x3
    summary(lm(y ~ x1_x3, data = d))
}

analyze_block_44 <- function(d) {
    d$x2_x3 <- d$x2 * d$x3
    summary(lm(y ~ x2_x3, data = d))
}

analyze_block_45 <- function(d) {
    tapply(d$y, d$x3, mean)
}

analyze_block_46 <- function(d) {
    d$x1_std <- d$x1/sd(d$x1)
    sd(d$x1_std)
}

analyze_block_47 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_48 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_49 <- function(d) {
    d$x1_std <- d$x1/sd(d$x1)
    sd(d$x1_std)
}

analyze_block_50 <- function(d) {
    summary(lm(y ~ x1_std + x2, data = d))
}

analyze_block_51 <- function(d) {
    summary(lm(y ~ x1_std + x3, data = d))
}

analyze_block_52 <- function(d) {
    summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_53 <- function(d) {
    summary(lm(y ~ x1_std + x2 + x3, data = d))
}

analyze_block_54 <- function(d) {
    hist(d$x1_std, main = "Histogram of Standardized x1")
}

analyze_block_55 <- function(d) {
    plot(d$x1_std, d$y, main = "Scatterplot of Standardized x1 vs y")
}

analyze_block_56 <- function(d) {
    boxplot(y ~ x3, data = d, main = "Boxplot of y by x3")
}

analyze_block_57 <- function(d) {
    mean(d$y[d$x3 == 1]) - mean(d$y[d$x3 == 0])
}

analyze_block_58 <- function(d) {
    cor(d$x1_std, d$y)
}

analyze_block_59 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_60 <- function(d) {
    cor(d$x3, d$y)
}

analyze_block_61 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 61]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_62 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 62]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_63 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 63]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_64 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 64]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_65 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 65]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_66 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 66]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_67 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 67]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_68 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 68]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_69 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 69]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_70 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 70]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_71 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 71]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_72 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 72]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_73 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 73]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_74 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 74]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_75 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 75]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_76 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 76]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_77 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 77]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_78 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 78]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_79 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 79]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_80 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 80]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_81 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 81]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_82 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 82]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_83 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 83]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_84 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 84]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_85 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 85]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_86 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 86]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_87 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 87]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_88 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 88]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_89 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 89]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_90 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 90]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_91 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 91]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_92 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 92]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_93 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 93]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_94 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 94]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_95 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 95]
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
res_56 <- analyze_block_56(d)
res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
res_70 <- analyze_block_70(d)
res_71 <- analyze_block_71(d)
res_72 <- analyze_block_72(d)
res_73 <- analyze_block_73(d)
res_74 <- analyze_block_74(d)
res_75 <- analyze_block_75(d)
res_76 <- analyze_block_76(d)
res_77 <- analyze_block_77(d)
res_78 <- analyze_block_78(d)
res_79 <- analyze_block_79(d)
res_80 <- analyze_block_80(d)
res_81 <- analyze_block_81(d)
res_82 <- analyze_block_82(d)
res_83 <- analyze_block_83(d)
res_84 <- analyze_block_84(d)
res_85 <- analyze_block_85(d)
res_86 <- analyze_block_86(d)
res_87 <- analyze_block_87(d)
res_88 <- analyze_block_88(d)
res_89 <- analyze_block_89(d)
res_90 <- analyze_block_90(d)
res_91 <- analyze_block_91(d)
res_92 <- analyze_block_92(d)
res_93 <- analyze_block_93(d)
res_94 <- analyze_block_94(d)
res_95 <- analyze_block_95(d)

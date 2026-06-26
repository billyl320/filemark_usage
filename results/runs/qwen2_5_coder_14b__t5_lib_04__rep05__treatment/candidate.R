# Analysis library: sales forecasting
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- sample(50:100, size = 1)
    g <- sample(c("a", "b"), size = n, replace = TRUE)
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n)
    data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_2 <- function(d) {
    cor_x1_x2 <- cor(d$x1, d$x2)
    list(correlation = cor_x1_x2)
}

analyze_block_3 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_4 <- function(d) {
    pred_y <- predict(analyze_block_3(d))
    list(predictions = pred_y)
}

analyze_block_5 <- function(d) {
    resids <- residuals(analyze_block_3(d))
    list(residuals = resids)
}

analyze_block_6 <- function(d) {
    anova_table <- anova(analyze_block_3(d))
    anova_table
}

analyze_block_7 <- function(d) {
    plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y")
}

analyze_block_8 <- function(d) {
    plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y")
}

analyze_block_9 <- function(d) {
    boxplot(y ~ g, data = d, main = "Boxplot of y by Group", 
        xlab = "Group", ylab = "y")
}

analyze_block_10 <- function(d) {
    summary_y <- summary(d$y)
    list(min = summary_y[["Min."]], max = summary_y[["Max."]], 
        mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_11 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_12 <- function(d) {
    cor_x1_x2 <- cor(d$x1, d$x2)
    list(correlation = cor_x1_x2)
}

analyze_block_13 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_14 <- function(d) {
    pred_y <- predict(analyze_block_13(d))
    list(predictions = pred_y)
}

analyze_block_15 <- function(d) {
    resids <- residuals(analyze_block_13(d))
    list(residuals = resids)
}

analyze_block_16 <- function(d) {
    anova_table <- anova(analyze_block_13(d))
    anova_table
}

analyze_block_17 <- function(d) {
    plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y")
}

analyze_block_18 <- function(d) {
    plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y")
}

analyze_block_19 <- function(d) {
    boxplot(y ~ g, data = d, main = "Boxplot of y by Group", 
        xlab = "Group", ylab = "y")
}

analyze_block_20 <- function(d) {
    summary_y <- summary(d$y)
    list(min = summary_y[["Min."]], max = summary_y[["Max."]], 
        mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_21 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_22 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_gt_1 = cnt)
}

analyze_block_23 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_24 <- function(d) {
    pred_y <- predict(analyze_block_23(d))
    list(predictions = pred_y)
}

analyze_block_25 <- function(d) {
    resids <- residuals(analyze_block_23(d))
    list(residuals = resids)
}

analyze_block_26 <- function(d) {
    anova_table <- anova(analyze_block_23(d))
    anova_table
}

analyze_block_27 <- function(d) {
    plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y")
}

analyze_block_28 <- function(d) {
    plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y")
}

analyze_block_29 <- function(d) {
    boxplot(y ~ g, data = d, main = "Boxplot of y by Group", 
        xlab = "Group", ylab = "y")
}

analyze_block_30 <- function(d) {
    summary_y <- summary(d$y)
    list(min = summary_y[["Min."]], max = summary_y[["Max."]], 
        mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_31 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_32 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_gt_1 = cnt)
}

analyze_block_33 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_34 <- function(d) {
    resids <- residuals(analyze_block_33(d))
    list(residuals = resids)
}

analyze_block_35 <- function(d) {
    anova_table <- anova(analyze_block_33(d))
    anova_table
}

analyze_block_36 <- function(d) {
    plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y")
}

analyze_block_37 <- function(d) {
    plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y")
}

analyze_block_38 <- function(d) {
    boxplot(y ~ g, data = d, main = "Boxplot of y by Group", 
        xlab = "Group", ylab = "y")
}

analyze_block_39 <- function(d) {
    summary_y <- summary(d$y)
    list(min = summary_y[["Min."]], max = summary_y[["Max."]], 
        mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_40 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_41 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 41]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_42 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 42]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_43 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_44 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 44]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_45 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 45]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_46 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 46]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_47 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 47]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_48 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_49 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 49]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 50]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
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

# Analysis library: genomics QC
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    x3 <- rnorm(n, mean = 5)
    x3[sample(1:n, 20)] <- NA
    g <- sample(c("A", "B", "C"), n, replace = TRUE)
    y <- 2 * x1 + 0.5 * x2 + rnorm(n)
    data.frame(x1, x2, x3, g, y)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    sd(d$x1)
}

analyze_block_3 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
    table(d$g)
}

analyze_block_5 <- function(d) {
    mean(d$y)
}

analyze_block_6 <- function(d) {
    median(d$y)
}

analyze_block_7 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_8 <- function(d) {
    hist(d$x1, breaks = 10)
}

analyze_block_9 <- function(d) {
    plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
    boxplot(d$y ~ d$g)
}

analyze_block_11 <- function(d) {
    model <- lm(y ~ x1, data = d)
    summary(model)
}

analyze_block_12 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    summary(model)
}

analyze_block_13 <- function(d) {
    model <- lm(y ~ x1 * x2, data = d)
    summary(model)
}

analyze_block_14 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3, data = d)
    summary(model)
}

analyze_block_15 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    summary(model)
}

analyze_block_16 <- function(d) {
    d$x1_sq <- d$x1^2
    model <- lm(y ~ x1 + x1_sq, data = d)
    summary(model)
}

analyze_block_17 <- function(d) {
    d$x1_x2 <- d$x1 * d$x2
    model <- lm(y ~ x1 + x2 + x1_x2, data = d)
    summary(model)
}

analyze_block_18 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3, data = d)
    anova(model)
}

analyze_block_19 <- function(d) {
    pairs(d[, c("x1", "x2", "y")])
}

analyze_block_20 <- function(d) {
    plot(d$x1, d$x2)
}

analyze_block_21 <- function(d) {
    model <- lm(y ~ x1, data = d)
    predict(model, newdata = data.frame(x1 = c(0, 1, 2)))
}

analyze_block_22 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_24 <- function(d) {
    d_no_na <- d[!is.na(d$x3), ]
    mean(d_no_na$x3)
}

analyze_block_25 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_26 <- function(d) {
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_27 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    coef(model)
}

analyze_block_28 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    residuals(model)
}

analyze_block_29 <- function(d) {
    plot(residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_30 <- function(d) {
    hist(residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_31 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_32 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_33 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_34 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    confint(model)
}

analyze_block_36 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    predict(model, newdata = data.frame(x1 = 1, x2 = 2), interval = "confidence")
}

analyze_block_37 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    rsq <- summary(model)$r.squared
    rsq
}

analyze_block_38 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    fstat <- summary(model)$fstatistic
    fstat
}

analyze_block_39 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    pvalue <- summary(model)$coefficients[, "Pr(>|t|)"]
    pvalue
}

analyze_block_40 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    plot(model$fitted.values, model$residuals)
    abline(h = 0, col = "red")
}

analyze_block_41 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    qqnorm(model$residuals)
    qqline(model$residuals)
}

analyze_block_42 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    shapiro.test(model$residuals)
}

analyze_block_43 <- function(d) {
    d$x1_x2 <- d$x1 * d$x2
    model <- lm(y ~ x1 + x2 + x1_x2, data = d)
    summary(model)
}

analyze_block_44 <- function(d) {
    d$x1_sq <- d$x1^2
    model <- lm(y ~ x1 + x2 + x1_sq, data = d)
    summary(model)
}

analyze_block_45 <- function(d) {
    d$x2_sq <- d$x2^2
    model <- lm(y ~ x1 + x2 + x2_sq, data = d)
    summary(model)
}

analyze_block_46 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    anova(model)
}

analyze_block_47 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3, data = d)
    anova(model)
}

analyze_block_48 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    anova(model)
}

analyze_block_49 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    summary(model)
}

analyze_block_50 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    plot(model)
}

analyze_block_51 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 51]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_52 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 52]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_53 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 53]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_54 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 54]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_55 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 55]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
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

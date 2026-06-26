# Analysis library: sensor calibration
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- runif(n, min = 0, max = 10)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    y <- 2 * x1 + 3 * x2 + ifelse(g == "A", 5, -5) + rnorm(n, 
        sd = 2)
    data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
    summary(d$x2)
}

analyze_block_3 <- function(d) {
    table(d$g)
}

analyze_block_4 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
    lm(y ~ x1, data = d)
}

analyze_block_6 <- function(d) {
    predict(lm(y ~ x1, data = d), newdata = data.frame(x1 = seq(min(d$x1), 
        max(d$x1), length.out = 10)))
}

analyze_block_7 <- function(d) {
    residuals(lm(y ~ x1, data = d))
}

analyze_block_8 <- function(d) {
    summary(lm(y ~ x1, data = d))
}

analyze_block_9 <- function(d) {
    plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
    abline(lm(y ~ x1, data = d), col = "red")
}

analyze_block_10 <- function(d) {
    boxplot(y ~ g, data = d, main = "Boxplot of y by Group", 
        xlab = "Group", ylab = "y")
}

analyze_block_11 <- function(d) {
    aov(y ~ g, data = d)
}

analyze_block_12 <- function(d) {
    lm(y ~ x1 + x2, data = d)
}

analyze_block_13 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_14 <- function(d) {
    predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = seq(min(d$x1), 
        max(d$x1), length.out = 10), x2 = mean(d$x2)))
}

analyze_block_15 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt)
}

analyze_block_16 <- function(d) {
    plot(d$x1, d$y, col = ifelse(d$g == "A", "red", "blue"), 
        main = "Plot of y vs x1 by Group", xlab = "x1", ylab = "y")
}

analyze_block_17 <- function(d) {
    x3 <- rnorm(n)
    list(mean_x3 = mean(x3), sd_x3 = sd(x3))
}

analyze_block_18 <- function(d) {
    by(d$y, d$g, summary)
}

analyze_block_19 <- function(d) {
    z_x1 <- scale(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_20 <- function(d) {
    prop <- sum(d$x1 > 1)/nrow(d)
    list(proportion_x1_greater_than_1 = prop)
}

analyze_block_21 <- function(d) {
    lm(y ~ x1 + g, data = d)
}

analyze_block_22 <- function(d) {
    summary(lm(y ~ x1 + g, data = d))
}

analyze_block_23 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    list(group_means_y = gm)
}

analyze_block_24 <- function(d) {
    d$x1_scaled <- ave(d$x1, d$g, FUN = scale)
    list(x1_scaled_by_group = d$x1_scaled)
}

analyze_block_25 <- function(d) {
    prop_by_group <- by(d$x1, d$g, function(x) sum(x > 1)/length(x))
    list(proportion_x1_greater_than_1_by_group = prop_by_group)
}

analyze_block_26 <- function(d) {
    lm(y ~ x1 + x2 + g, data = d)
}

analyze_block_27 <- function(d) {
    summary(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_28 <- function(d) {
    predict(lm(y ~ x1 + x2 + g, data = d), newdata = data.frame(x1 = seq(min(d$x1), 
        max(d$x1), length.out = 10), x2 = mean(d$x2), g = "A"))
}

analyze_block_29 <- function(d) {
    residuals(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_30 <- function(d) {
    plot(d$x1, d$y, col = ifelse(d$g == "A", "red", "blue"), 
        main = "Plot of y vs x1 by Group with Regression Lines", 
        xlab = "x1", ylab = "y")
    abline(lm(y ~ x1 + g, data = d), col = c("red", "blue"))
}

analyze_block_31 <- function(d) {
    aov(y ~ g + x1, data = d)
}

analyze_block_32 <- function(d) {
    lm(y ~ x1 + x2 + g + x1:g, data = d)
}

analyze_block_33 <- function(d) {
    summary(lm(y ~ x1 + x2 + g + x1:g, data = d))
}

analyze_block_34 <- function(d) {
    predict(lm(y ~ x1 + x2 + g + x1:g, data = d), newdata = data.frame(x1 = seq(min(d$x1), 
        max(d$x1), length.out = 10), x2 = mean(d$x2), g = "A"))
}

analyze_block_35 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt)
}

analyze_block_36 <- function(d) {
    plot(d$x2, d$y, col = ifelse(d$g == "A", "red", "blue"), 
        main = "Plot of y vs x2 by Group with Regression Lines", 
        xlab = "x2", ylab = "y")
    abline(lm(y ~ x2 + g, data = d), col = c("red", "blue"))
}

analyze_block_37 <- function(d) {
    aov(y ~ g + x2, data = d)
}

analyze_block_38 <- function(d) {
    lm(y ~ x1 + x2 + g + x2:g, data = d)
}

analyze_block_39 <- function(d) {
    summary(lm(y ~ x1 + x2 + g + x2:g, data = d))
}

analyze_block_40 <- function(d) {
    predict(lm(y ~ x1 + x2 + g + x2:g, data = d), newdata = data.frame(x1 = mean(d$x1), 
        x2 = seq(min(d$x2), max(d$x2), length.out = 10), g = "A"))
}

analyze_block_41 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_42 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 42]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_43 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 43]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_44 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 44]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 45]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_46 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_47 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 47]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 48]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_49 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 49]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_50 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 50]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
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

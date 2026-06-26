# Analysis library: sensor calibration
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- runif(n)
    x3 <- sample(c(0, 1), n, replace = TRUE)
    g <- sample(c("A", "B", "C"), n, replace = TRUE)
    y <- 2 * x1 + 0.5 * x2 + x3 + ifelse(g == "A", 1, 0) + rnorm(n, 
        0, 0.5)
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
    sd(d$x2)
}

analyze_block_3 <- function(d) {
    mean(d$x3)
}

analyze_block_4 <- function(d) {
    table(d$g)
}

analyze_block_5 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    summary(model)$coefficients
}

analyze_block_7 <- function(d) {
    boxplot(d$y ~ d$g)
}

analyze_block_8 <- function(d) {
    plot(d$x1, d$y)
}

analyze_block_9 <- function(d) {
    hist(d$y, main = "Histogram of y")
}

analyze_block_10 <- function(d) {
    pairs(d[, c("x1", "x2", "y")])
}

analyze_block_11 <- function(d) {
    model <- lm(y ~ x1 * x2, data = d)
    summary(model)$coefficients
}

analyze_block_12 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3, data = d)
    anova(model)
}

analyze_block_13 <- function(d) {
    d$x1_sq <- d$x1^2
    model <- lm(y ~ x1 + x1_sq, data = d)
    summary(model)$coefficients
}

analyze_block_14 <- function(d) {
    d$x1_x2 <- d$x1 * d$x2
    model <- lm(y ~ x1 + x2 + x1_x2, data = d)
    summary(model)$coefficients
}

analyze_block_15 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    plot(model$fitted.values, model$residuals)
}

analyze_block_16 <- function(d) {
    qqnorm(model$residuals)
    qqline(model$residuals)
}

analyze_block_17 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x1, y = y, color = g)) + geom_point() + 
        geom_smooth(method = "lm")
}

analyze_block_18 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x2, y = y, color = g)) + geom_point() + 
        geom_smooth(method = "lm")
}

analyze_block_19 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x3, y = y, color = g)) + geom_point() + 
        geom_smooth(method = "lm")
}

analyze_block_20 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = g, y = y)) + geom_boxplot()
}

analyze_block_21 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    confint(model)
}

analyze_block_22 <- function(d) {
    mean(d$x1[d$x1 > 1])
}

analyze_block_23 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_24 <- function(d) {
    sd(d$x1)
}

analyze_block_25 <- function(d) {
    sum(d$x3)
}

analyze_block_26 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_27 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    summary(model)$coefficients
}

analyze_block_28 <- function(d) {
    boxplot(d$y ~ d$g)
}

analyze_block_29 <- function(d) {
    plot(d$x1, d$y)
}

analyze_block_30 <- function(d) {
    hist(d$y, main = "Histogram of y")
}

analyze_block_31 <- function(d) {
    pairs(d[, c("x1", "x2", "y")])
}

analyze_block_32 <- function(d) {
    model <- lm(y ~ x1 * x2, data = d)
    summary(model)$coefficients
}

analyze_block_33 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3, data = d)
    anova(model)
}

analyze_block_34 <- function(d) {
    d$x1_sq <- d$x1^2
    model <- lm(y ~ x1 + x1_sq, data = d)
    summary(model)$coefficients
}

analyze_block_35 <- function(d) {
    d$x1_x2 <- d$x1 * d$x2
    model <- lm(y ~ x1 + x2 + x1_x2, data = d)
    summary(model)$coefficients
}

analyze_block_36 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    plot(model$fitted.values, model$residuals)
}

analyze_block_37 <- function(d) {
    qqnorm(model$residuals)
    qqline(model$residuals)
}

analyze_block_38 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x1, y = y, color = g)) + geom_point() + 
        geom_smooth(method = "lm")
}

analyze_block_39 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x2, y = y, color = g)) + geom_point() + 
        geom_smooth(method = "lm")
}

analyze_block_40 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x3, y = y, color = g)) + geom_point() + 
        geom_smooth(method = "lm")
}

analyze_block_41 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = g, y = y)) + geom_boxplot()
}

analyze_block_42 <- function(d) {
    model <- lm(y ~ x1 + x2 + x3 + g, data = d)
    confint(model)
}

analyze_block_43 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_44 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_45 <- function(d) {
    sd(d$x1)
}

analyze_block_46 <- function(d) {
    sum(d$x3)
}

analyze_block_47 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_48 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_49 <- function(d) {
    sd(d$x1)
}

analyze_block_50 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_51 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_52 <- function(d) {
    sd(d$x1)
}

analyze_block_53 <- function(d) {
    sum(d$x1 > 1)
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

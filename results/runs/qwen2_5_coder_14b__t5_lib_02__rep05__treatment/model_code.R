# ---- make_data ----
make_data <- function() {
    n <- 100
    d <- data.frame(
        x1 = rnorm(n),
        x2 = runif(n, min = 0, max = 10),
        y = rpois(n, lambda = 5),
        g = sample(letters[1:3], size = n, replace = TRUE)
    )
    return(d)
}

# ---- analyze_blocks ----
analyze_block_1 <- function(d) {
    # [block 1]
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    # [block 2]
    cor(d$x1, d$x2)
}

analyze_block_3 <- function(d) {
    # [block 3]
    lm(y ~ x1 + x2, data = d)
}

analyze_block_4 <- function(d) {
    # [block 4]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_5 <- function(d) {
    # [block 5]
    table(d$g)
}

analyze_block_6 <- function(d) {
    # [block 6]
    sd(d$x1)
}

analyze_block_7 <- function(d) {
    # [block 7]
    var(d$x2)
}

analyze_block_8 <- function(d) {
    # [block 8]
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
    # [block 9]
    range(d$x1)
}

analyze_block_10 <- function(d) {
    # [block 10]
    mean(d$y)
}

analyze_block_11 <- function(d) {
    # [block 11]
    median(d$x2)
}

analyze_block_12 <- function(d) {
    # [block 12]
    IQR(d$y)
}

analyze_block_13 <- function(d) {
    # [block 13]
    hist(d$x1, plot = FALSE)
}

analyze_block_14 <- function(d) {
    # [block 14]
    boxplot(d$y ~ d$g, plot = FALSE)
}

analyze_block_15 <- function(d) {
    # [block 15]
    summary(aov(y ~ g, data = d))
}

analyze_block_16 <- function(d) {
    # [block 16]
    t.test(y ~ g, data = d)
}

analyze_block_17 <- function(d) {
    # [block 17]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_18 <- function(d) {
    # [block 18]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_19 <- function(d) {
    # [block 19]
    sum(d$x1 > 1)
}

analyze_block_20 <- function(d) {
    # [block 20]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
}

analyze_block_21 <- function(d) {
    # [block 21]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_22 <- function(d) {
    # [block 22]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_23 <- function(d) {
    # [block 23]
    sum(d$x1 > 1)
}

analyze_block_24 <- function(d) {
    # [block 24]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
}

analyze_block_25 <- function(d) {
    # [block 25]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_26 <- function(d) {
    # [block 26]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_27 <- function(d) {
    # [block 27]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_28 <- function(d) {
    # [block 28]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_29 <- function(d) {
    # [block 29]
    sum(d$x1 > 1)
}

analyze_block_30 <- function(d) {
    # [block 30]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
}

analyze_block_31 <- function(d) {
    # [block 31]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_32 <- function(d) {
    # [block 32]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_33 <- function(d) {
    # [block 33]
    sum(d$x1 > 1)
}

analyze_block_34 <- function(d) {
    # [block 34]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
}

analyze_block_35 <- function(d) {
    # [block 35]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_36 <- function(d) {
    # [block 36]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_37 <- function(d) {
    # [block 37]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_38 <- function(d) {
    # [block 38]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_39 <- function(d) {
    # [block 39]
    sum(d$x1 > 1)
}

analyze_block_40 <- function(d) {
    # [block 40]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
}

analyze_block_41 <- function(d) {
    # [block 41]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
    # [block 42]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_43 <- function(d) {
    # [block 43]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_44 <- function(d) {
    # [block 44]
    sum(d$x1 > 1)
}

analyze_block_45 <- function(d) {
    # [block 45]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
}

analyze_block_46 <- function(d) {
    # [block 46]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_47 <- function(d) {
    # [block 47]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_48 <- function(d) {
    # [block 48]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_49 <- function(d) {
    # [block 49]
    sum(d$x1 > 1)
}

analyze_block_50 <- function(d) {
    # [block 50]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
}

analyze_block_51 <- function(d) {
    # [block 51]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_52 <- function(d) {
    # [block 52]
    aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_53 <- function(d) {
    # [block 53]
    (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_54 <- function(d) {
    # [block 54]
    sum(d$x1 > 1)
}

analyze_block_55 <- function(d) {
    # [block 55]
    m <- lm(y ~ x1 + x2, data = d)
    sqrt(mean(residuals(m)^2))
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

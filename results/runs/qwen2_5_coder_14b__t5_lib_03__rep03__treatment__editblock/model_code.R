# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 5, sd = 2)
    x2 <- runif(n, min = 0, max = 10)
    x3 <- rpois(n, lambda = 3)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
    g <- sample(c("A", "B"), n, replace = TRUE)
    
    data.frame(x1 = x1, x2 = x2, x3 = x3, y = y, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    # [block 1]
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    # [block 2]
    var(d$y)
}

analyze_block_3 <- function(d) {
    # [block 3]
    cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
    # [block 4]
    t.test(d$y ~ d$g)$p.value
}

analyze_block_5 <- function(d) {
    # [block 5]
    mu <- mean(d$x3, na.rm = TRUE)
    list(mu = mu)
}

analyze_block_6 <- function(d) {
    # [block 6]
    sd(d$x2)
}

analyze_block_7 <- function(d) {
    # [block 7]
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_8 <- function(d) {
    # [block 8]
    table(d$g)
}

analyze_block_9 <- function(d) {
    # [block 9]
    mean(d$x1[d$g == "A"])
}

analyze_block_10 <- function(d) {
    # [block 10]
    sd(d$x1[d$g == "B"])
}

analyze_block_11 <- function(d) {
    # [block 11]
    cor(d$x2, d$y)
}

analyze_block_12 <- function(d) {
    # [block 12]
    summary(d$x3)
}

analyze_block_13 <- function(d) {
    # [block 13]
    mean(d$x1[d$x1 > 0])
}

analyze_block_14 <- function(d) {
    # [block 14]
    sd(d$x1[d$g == "A"])
}

analyze_block_15 <- function(d) {
    # [block 15]
    cor(d$x1, d$x2)
}

analyze_block_16 <- function(d) {
    # [block 16]
    mean(d$x3[d$g == "B"], na.rm = TRUE)
}

analyze_block_17 <- function(d) {
    # [block 17]
    sd(d$x3[d$g == "A"])
}

analyze_block_18 <- function(d) {
    # [block 18]
    mean(d$x1 > 0, na.rm = TRUE)
}

analyze_block_19 <- function(d) {
    # [block 19]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_20 <- function(d) {
    # [block 20]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_21 <- function(d) {
    # [block 21]
    tapply(d$y, d$g, mean)
}

analyze_block_22 <- function(d) {
    # [block 22]
    sd(d$x3[d$g == "A"])
}

analyze_block_23 <- function(d) {
    # [block 23]
    mean(d$x1 > 0, na.rm = TRUE)
}

analyze_block_24 <- function(d) {
    # [block 24]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_25 <- function(d) {
    # [block 25]
    mu <- mean(d$x3, na.rm = TRUE)
    list(mu = mu)
}

analyze_block_26 <- function(d) {
    # [block 26]
    tapply(d$y, d$g, mean)
}

analyze_block_27 <- function(d) {
    # [block 27]
    sd(d$x3[d$g == "A"])
}

analyze_block_28 <- function(d) {
    # [block 28]
    mean(d$x1 > 0, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
    # [block 29]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_30 <- function(d) {
    # [block 30]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_31 <- function(d) {
    # [block 31]
    tapply(d$y, d$g, mean)
}

analyze_block_32 <- function(d) {
    # [block 32]
    sd(d$x3[d$g == "A"])
}

analyze_block_33 <- function(d) {
    # [block 33]
    mean(d$x1 > 0, na.rm = TRUE)
}

analyze_block_34 <- function(d) {
    # [block 34]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_35 <- function(d) {
    # [block 35]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_36 <- function(d) {
    # [block 36]
    tapply(d$y, d$g, mean)
}

analyze_block_37 <- function(d) {
    # [block 37]
    sd(d$x3[d$g == "A"])
}

analyze_block_38 <- function(d) {
    # [block 38]
    cnt <- sum(d$x1 > 1)
    list(cnt = cnt)
}

analyze_block_39 <- function(d) {
    # [block 39]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_40 <- function(d) {
    # [block 40]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_41 <- function(d) {
    # [block 41]
    tapply(d$y, d$g, mean)
}

analyze_block_42 <- function(d) {
    # [block 42]
    sd(d$x3[d$g == "A"])
}

analyze_block_43 <- function(d) {
    # [block 43]
    cnt <- sum(d$x1 > 1)
    list(cnt = cnt)
}

analyze_block_44 <- function(d) {
    # [block 44]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_45 <- function(d) {
    # [block 45]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_46 <- function(d) {
    # [block 46]
    tapply(d$y, d$g, mean)
}

analyze_block_47 <- function(d) {
    # [block 47]
    sd(d$x3[d$g == "A"])
}

analyze_block_48 <- function(d) {
    # [block 48]
    cnt <- sum(d$x1 > 1)
    list(cnt = cnt)
}

analyze_block_49 <- function(d) {
    # [block 49]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_50 <- function(d) {
    # [block 50]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_51 <- function(d) {
    # [block 51]
    tapply(d$y, d$g, mean)
}

analyze_block_52 <- function(d) {
    # [block 52]
    sd(d$x3[d$g == "A"])
}

analyze_block_53 <- function(d) {
    # [block 53]
    cnt <- sum(d$x1 > 1)
    list(cnt = cnt)
}

analyze_block_54 <- function(d) {
    # [block 54]
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_55 <- function(d) {
    # [block 55]
    mean(d$x3, na.rm = TRUE)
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

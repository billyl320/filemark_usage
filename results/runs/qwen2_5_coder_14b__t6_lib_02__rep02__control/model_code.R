# ---- data generation ----
make_data <- function() {
    set.seed(10)
    n <- sample.int(50, 1) + 49
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    y <- 2 * x1 - 3 * x2 + rnorm(n)
    d <- data.frame(x1 = x1, x2 = x2, g = g, y = y)
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    return(mean(d$x1))
}

analyze_block_2 <- function(d) {
    return(sd(d$x1))
}

analyze_block_3 <- function(d) {
    return(cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
    return(mean(d$x2))
}

analyze_block_5 <- function(d) {
    return(sd(d$x2))
}

analyze_block_6 <- function(d) {
    return(cor(d$x2, d$y))
}

analyze_block_7 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m)["x1"])
}

analyze_block_8 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m)["x2"])
}

analyze_block_9 <- function(d) {
    return(mean(d$y))
}

analyze_block_10 <- function(d) {
    return(sd(d$y))
}

analyze_block_11 <- function(d) {
    return(length(unique(d$g)))
}

analyze_block_12 <- function(d) {
    return(table(d$g)["A"])
}

analyze_block_13 <- function(d) {
    return(table(d$g)["B"])
}

analyze_block_14 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_15 <- function(d) {
    return(sd(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
    return(cor(d$x3, d$y, use = "complete.obs"))
}

analyze_block_17 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = d)
    return(coef(m)["x1"])
}

analyze_block_18 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = d)
    return(coef(m)["x2"])
}

analyze_block_19 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = d)
    return(coef(m)["x3"])
}

analyze_block_20 <- function(d) {
    return(mean(d$x1[d$g == "A"]))
}

analyze_block_21 <- function(d) {
    return(sd(d$x1[d$g == "A"]))
}

analyze_block_22 <- function(d) {
    return(cor(d$x1[d$g == "A"], d$y[d$g == "A"]))
}

analyze_block_23 <- function(d) {
    return(mean(d$x2[d$g == "A"]))
}

analyze_block_24 <- function(d) {
    return(sd(d$x2[d$g == "A"]))
}

analyze_block_25 <- function(d) {
    return(cor(d$x2[d$g == "A"], d$y[d$g == "A"]))
}

analyze_block_26 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, g == "A"))
    return(coef(m)["x1"])
}

analyze_block_27 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, g == "A"))
    return(coef(m)["x2"])
}

analyze_block_28 <- function(d) {
    return(mean(d$x1[d$g == "B"]))
}

analyze_block_29 <- function(d) {
    return(sd(d$x1[d$g == "B"]))
}

analyze_block_30 <- function(d) {
    return(cor(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_31 <- function(d) {
    return(mean(d$x2[d$g == "B"]))
}

analyze_block_32 <- function(d) {
    return(sd(d$x2[d$g == "B"]))
}

analyze_block_33 <- function(d) {
    return(cor(d$x2[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_34 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, g == "B"))
    return(coef(m)["x1"])
}

analyze_block_35 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, g == "B"))
    return(coef(m)["x2"])
}

analyze_block_36 <- function(d) {
    return(mean(d$x3[d$g == "A"], na.rm = TRUE))
}

analyze_block_37 <- function(d) {
    return(sd(d$x3[d$g == "A"], na.rm = TRUE))
}

analyze_block_38 <- function(d) {
    return(cor(d$x3[d$g == "A"], d$y[d$g == "A"], use = "complete.obs"))
}

analyze_block_39 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = subset(d, g == "A"))
    return(coef(m)["x1"])
}

analyze_block_40 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = subset(d, g == "A"))
    return(coef(m)["x2"])
}

analyze_block_41 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = subset(d, g == "A"))
    return(coef(m)["x3"])
}

analyze_block_42 <- function(d) {
    return(mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_43 <- function(d) {
    return(sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_44 <- function(d) {
    return(cor(d$x3[d$g == "B"], d$y[d$g == "B"], use = "complete.obs"))
}

analyze_block_45 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = subset(d, g == "B"))
    return(coef(m)["x1"])
}

analyze_block_46 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = subset(d, g == "B"))
    return(coef(m)["x2"])
}

analyze_block_47 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = subset(d, g == "B"))
    return(coef(m)["x3"])
}

analyze_block_48 <- function(d) {
    return(mean(d$y[d$g == "A"]))
}

analyze_block_49 <- function(d) {
    return(sd(d$y[d$g == "A"]))
}

analyze_block_50 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, g == "A"))
    return(coef(m)["(Intercept)"])
}

analyze_block_51 <- function(d) {
    return(mean(d$y[d$g == "B"]))
}

analyze_block_52 <- function(d) {
    return(sd(d$y[d$g == "B"]))
}

analyze_block_53 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, g == "B"))
    return(coef(m)["(Intercept)"])
}

analyze_block_54 <- function(d) {
    return(sum(d$x1 > 1))
}

analyze_block_55 <- function(d) {
    return(sum(d$x2 > 1))
}

analyze_block_56 <- function(d) {
    return(sum(d$x3 > 1, na.rm = TRUE))
}

analyze_block_57 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m)["(Intercept)"])
}

analyze_block_58 <- function(d) {
    m <- lm(y ~ x1 + x2 + x3, data = d)
    return(coef(m)["(Intercept)"])
}

analyze_block_59 <- function(d) {
    return(mean(d$y[d$x1 > 1]))
}

analyze_block_60 <- function(d) {
    return(sd(d$y[d$x1 > 1]))
}

analyze_block_61 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, x1 > 1))
    return(coef(m)["x1"])
}

analyze_block_62 <- function(d) {
    return(mean(d$y[d$g == "A"]))
}

analyze_block_63 <- function(d) {
    return(mean(d$y[d$g == "B"]))
}

analyze_block_64 <- function(d) {
    return(sum(d$x1 > 1))
}

analyze_block_65 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m)["x2"])
}

analyze_block_66 <- function(d) {
    return(mean(d$y[d$x2 > 1]))
}

analyze_block_67 <- function(d) {
    return(sd(d$y[d$x2 > 1]))
}

analyze_block_68 <- function(d) {
    m <- lm(y ~ x1 + x2, data = subset(d, x2 > 1))
    return(coef(m)["x2"])
}

analyze_block_69 <- function(d) {
    return(sum(d$x1 > 1))
}

analyze_block_70 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m)["x1"])
}

# ---- driver code ----
d <- make_data()

results <- list(
    block_1 = analyze_block_1(d),
    block_2 = analyze_block_2(d),
    block_3 = analyze_block_3(d),
    block_4 = analyze_block_4(d),
    block_5 = analyze_block_5(d),
    block_6 = analyze_block_6(d),
    block_7 = analyze_block_7(d),
    block_8 = analyze_block_8(d),
    block_9 = analyze_block_9(d),
    block_10 = analyze_block_10(d),
    block_11 = analyze_block_11(d),
    block_12 = analyze_block_12(d),
    block_13 = analyze_block_13(d),
    block_14 = analyze_block_14(d),
    block_15 = analyze_block_15(d),
    block_16 = analyze_block_16(d),
    block_17 = analyze_block_17(d),
    block_18 = analyze_block_18(d),
    block_19 = analyze_block_19(d),
    block_20 = analyze_block_20(d),
    block_21 = analyze_block_21(d),
    block_22 = analyze_block_22(d),
    block_23 = analyze_block_23(d),
    block_24 = analyze_block_24(d),
    block_25 = analyze_block_25(d),
    block_26 = analyze_block_26(d),
    block_27 = analyze_block_27(d),
    block_28 = analyze_block_28(d),
    block_29 = analyze_block_29(d),
    block_30 = analyze_block_30(d),
    block_31 = analyze_block_31(d),
    block_32 = analyze_block_32(d),
    block_33 = analyze_block_33(d),
    block_34 = analyze_block_34(d),
    block_35 = analyze_block_35(d),
    block_36 = analyze_block_36(d),
    block_37 = analyze_block_37(d),
    block_38 = analyze_block_38(d),
    block_39 = analyze_block_39(d),
    block_40 = analyze_block_40(d),
    block_41 = analyze_block_41(d),
    block_42 = analyze_block_42(d),
    block_43 = analyze_block_43(d),
    block_44 = analyze_block_44(d),
    block_45 = analyze_block_45(d),
    block_46 = analyze_block_46(d),
    block_47 = analyze_block_47(d),
    block_48 = analyze_block_48(d),
    block_49 = analyze_block_49(d),
    block_50 = analyze_block_50(d),
    block_51 = analyze_block_51(d),
    block_52 = analyze_block_52(d),
    block_53 = analyze_block_53(d),
    block_54 = analyze_block_54(d),
    block_55 = analyze_block_55(d),
    block_56 = analyze_block_56(d),
    block_57 = analyze_block_57(d),
    block_58 = analyze_block_58(d),
    block_59 = analyze_block_59(d),
    block_60 = analyze_block_60(d),
    block_61 = analyze_block_61(d),
    block_62 = analyze_block_62(d),
    block_63 = analyze_block_63(d),
    block_64 = analyze_block_64(d),
    block_65 = analyze_block_65(d),
    block_66 = analyze_block_66(d),
    block_67 = analyze_block_67(d),
    block_68 = analyze_block_68(d),
    block_69 = analyze_block_69(d),
    block_70 = analyze_block_70(d)
)

print(results)

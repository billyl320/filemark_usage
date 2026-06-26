# Analysis library: genomics QC
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    x3 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + 0.5 * x3 + rnorm(n, sd = 0.5)
    d <- data.frame(x1, x2, x3, y)
    return(d)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(summary(m))
}

analyze_block_2 <- function(d) {
    return(cor(d[, c("x1", "x2", "x3")]))
}

analyze_block_3 <- function(d) {
    return(table(d$x1 > 0))
}

analyze_block_4 <- function(d) {
    return(summary(d$y))
}

analyze_block_5 <- function(d) {
    return(sd(d$x1))
}

analyze_block_6 <- function(d) {
    return(range(d$x2))
}

analyze_block_7 <- function(d) {
    return(quantile(d$x3, probs = c(0.25, 0.75)))
}

analyze_block_8 <- function(d) {
    return(hist(d$y, breaks = 10))
}

analyze_block_9 <- function(d) {
    return(plot(d$x1, d$y))
}

analyze_block_10 <- function(d) {
    return(boxplot(d$x2))
}

analyze_block_11 <- function(d) {
    return(pairs(d[, c("x1", "x2", "x3", "y")]))
}

analyze_block_12 <- function(d) {
    return(nrow(d))
}

analyze_block_13 <- function(d) {
    return(colnames(d))
}

analyze_block_14 <- function(d) {
    return(class(d))
}

analyze_block_15 <- function(d) {
    return(str(d))
}

analyze_block_16 <- function(d) {
    return(head(d))
}

analyze_block_17 <- function(d) {
    return(tail(d))
}

analyze_block_18 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

analyze_block_19 <- function(d) {
    return(d$x1[d$x1 > 2])
}

analyze_block_20 <- function(d) {
    return(d$x2[d$x2 < -1])
}

analyze_block_21 <- function(d) {
    return(d$x3[d$x3 == 0])
}

analyze_block_22 <- function(d) {
    return(d$y[d$y > 5])
}

analyze_block_23 <- function(d) {
    return(d$x1[d$x2 > 1])
}

analyze_block_24 <- function(d) {
    return(d$x2[d$x3 < -2])
}

analyze_block_25 <- function(d) {
    return(d$y[d$x1 > 0 & d$x2 < 0])
}

analyze_block_26 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m))
}

analyze_block_27 <- function(d) {
    return(residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_28 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    return(gm)
}

analyze_block_29 <- function(d) {
    return(d$x1[order(d$y)])
}

analyze_block_30 <- function(d) {
    return(d$x2[order(d$x1, decreasing = TRUE)])
}

analyze_block_31 <- function(d) {
    return(d$x3[order(d$x3)])
}

analyze_block_32 <- function(d) {
    return(d$y[order(d$y, decreasing = TRUE)])
}

analyze_block_33 <- function(d) {
    return(d[d$x1 > 1, ])
}

analyze_block_34 <- function(d) {
    return(d[d$x2 < -1, ])
}

analyze_block_35 <- function(d) {
    return(d[d$x3 == 0, ])
}

analyze_block_36 <- function(d) {
    return(d[d$y > 5, ])
}

analyze_block_37 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    return(mu)
}

analyze_block_38 <- function(d) {
    return(aggregate(y ~ x1, data = d, mean))
}

analyze_block_39 <- function(d) {
    return(aggregate(x2 ~ x3, data = d, median))
}

analyze_block_40 <- function(d) {
    return(aggregate(x1 ~ y, data = d, sd))
}

analyze_block_41 <- function(d) {
    return(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_42 <- function(d) {
    return(aov(y ~ x1 + x2 + x3, data = d))
}

analyze_block_43 <- function(d) {
    return(predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 1, 
        x2 = 1)))
}

analyze_block_44 <- function(d) {
    return(plot(predict(lm(y ~ x1 + x2, data = d)), d$y))
}

analyze_block_45 <- function(d) {
    return(summary(lm(y ~ x1 * x2, data = d)))
}

analyze_block_46 <- function(d) {
    return(d$x1 + d$x2)
}

analyze_block_47 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    return(mu)
}

analyze_block_48 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    return(gm)
}

analyze_block_49 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    return(z)
}

analyze_block_50 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

analyze_block_51 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(summary(m))
}

analyze_block_52 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    return(mu)
}

analyze_block_53 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    return(gm)
}

analyze_block_54 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    return(z)
}

analyze_block_55 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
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

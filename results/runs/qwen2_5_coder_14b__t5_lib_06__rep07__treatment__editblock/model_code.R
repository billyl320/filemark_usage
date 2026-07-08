# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 3 + 2*x1 + 5*x2 + rnorm(n, sd = 2)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)          # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
}                                      # [block 2]

analyze_block_3 <- function(d) {
    cor(d$x1, d$y)
}                                          # [block 3]

analyze_block_4 <- function(d) {
    lm(y ~ x1 + x2, data = subset(d, g == "A"))
}                                        # [block 4]

analyze_block_5 <- function(d) {
    lm(y ~ x1 + x2, data = subset(d, g == "B"))
}                                        # [block 5]

analyze_block_6 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}                                      # [block 6]

analyze_block_7 <- function(d) {
    plot(d$x2, d$y, main = "Plot of y vs x2", xlab = "x2", ylab = "y")
}                                      # [block 7]

analyze_block_8 <- function(d) {
    cor(d$x2, d$y)
}                                          # [block 8]

analyze_block_9 <- function(d) {
    lm(y ~ x1 + x2, data = subset(d, g == "A"))
}                                        # [block 9]

analyze_block_10 <- function(d) {
    lm(y ~ x1 + x2, data = subset(d, g == "B"))
}                                       # [block 10]

analyze_block_11 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}                                      # [block 11]

analyze_block_12 <- function(d) {
    plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
}                                      # [block 12]

analyze_block_13 <- function(d) {
    cor(d$x1, d$y)
}                                          # [block 13]

analyze_block_14 <- function(d) {
    lm(y ~ x1 + x2, data = subset(d, g == "A"))
}                                        # [block 14]

analyze_block_15 <- function(d) {
    lm(y ~ x1 + x2, data = subset(d, g == "B"))
}                                       # [block 15]

analyze_block_16 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}                                      # [block 16]

analyze_block_17 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)          # [block 17]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

analyze_block_18 <- function(d) {
    tapply(d$y, d$g, mean)                 # [block 18]
}

analyze_block_19 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 19]
    list(z = z)
}

analyze_block_20 <- function(d) {
    cnt <- sum(d$x1 > 1)                   # [block 20]
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_21 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)          # [block 21]
    summary(m)
}

analyze_block_22 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)          # [block 22]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

analyze_block_23 <- function(d) {
    tapply(d$y, d$g, mean)                 # [block 23]
}

analyze_block_24 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 24]
    list(z = z)
}

analyze_block_25 <- function(d) {
    cnt <- sum(d$x1 > 1)                   # [block 25]
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_26 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)          # [block 26]
    summary(m)
}

analyze_block_27 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)          # [block 27]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

analyze_block_28 <- function(d) {
    tapply(d$y, d$g, mean)                 # [block 28]
}

analyze_block_29 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 29]
    list(z = z)
}

analyze_block_30 <- function(d) {
    cnt <- sum(d$x1 > 1)                   # [block 30]
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_31 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)          # [block 31]
    summary(m)
}

analyze_block_32 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)          # [block 32]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

analyze_block_33 <- function(d) {
    tapply(d$y, d$g, mean)                 # [block 33]
}

analyze_block_34 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 34]
    list(z = z)
}

analyze_block_35 <- function(d) {
    cnt <- sum(d$x1 > 1)                   # [block 35]
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_36 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)          # [block 36]
    summary(m)
}

analyze_block_37 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)          # [block 37]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

analyze_block_38 <- function(d) {
    tapply(d$y, d$g, mean)                 # [block 38]
}

analyze_block_39 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 39]
    list(z = z)
}

analyze_block_40 <- function(d) {
    cnt <- sum(d$x1 > 1)                   # [block 40]
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_41 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)          # [block 41]
    summary(m)
}

analyze_block_42 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)          # [block 42]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

analyze_block_43 <- function(d) {
    tapply(d$y, d$g, mean)                 # [block 43]
}

analyze_block_44 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 44]
    list(z = z)
}

analyze_block_45 <- function(d) {
    cnt <- sum(d$x1 > 1)                   # [block 45]
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

# ---- main execution ----
d <- make_data()

res_list <- list(
    analyze_block_1(d),
    analyze_block_2(d),
    analyze_block_3(d),
    analyze_block_4(d),
    analyze_block_5(d),
    analyze_block_6(d),
    analyze_block_7(d),
    analyze_block_8(d),
    analyze_block_9(d),
    analyze_block_10(d),
    analyze_block_11(d),
    analyze_block_12(d),
    analyze_block_13(d),
    analyze_block_14(d),
    analyze_block_15(d),
    analyze_block_16(d),
    analyze_block_17(d),
    analyze_block_18(d),
    analyze_block_19(d),
    analyze_block_20(d),
    analyze_block_21(d),
    analyze_block_22(d),
    analyze_block_23(d),
    analyze_block_24(d),
    analyze_block_25(d),
    analyze_block_26(d),
    analyze_block_27(d),
    analyze_block_28(d),
    analyze_block_29(d),
    analyze_block_30(d),
    analyze_block_31(d),
    analyze_block_32(d),
    analyze_block_33(d),
    analyze_block_34(d),
    analyze_block_35(d),
    analyze_block_36(d),
    analyze_block_37(d),
    analyze_block_38(d),
    analyze_block_39(d),
    analyze_block_40(d),
    analyze_block_41(d),
    analyze_block_42(d),
    analyze_block_43(d),
    analyze_block_44(d),
    analyze_block_45(d)
)

# Print results
lapply(res_list, print)

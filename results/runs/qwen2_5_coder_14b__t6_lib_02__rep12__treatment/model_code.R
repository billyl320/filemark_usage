# ---- functions ----

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:4], n, replace = TRUE)
    data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_3 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_4 <- function(d) {
    summary(d)
}

analyze_block_5 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_7 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 7]
    coef(m)
}

analyze_block_8 <- function(d) {
    predict(m, newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

analyze_block_9 <- function(d) {
    residuals(m)
}

analyze_block_10 <- function(d) {
    plot(residuals(m), main = "Residual Plot", ylab = "Residuals")
}

analyze_block_11 <- function(d) {
    qqnorm(residuals(m))
}

analyze_block_12 <- function(d) {
    boxplot(d$y ~ d$g, main = "Boxplot of y by g", xlab = "Group", ylab = "y")
}

analyze_block_13 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_14 <- function(d) {
    var(d$y)
}

analyze_block_15 <- function(d) {
    sd(d$y)
}

analyze_block_16 <- function(d) {
    IQR(d$y)
}

analyze_block_17 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_18 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_19 <- function(d) {
    median(d$x3, na.rm = TRUE)
}

analyze_block_20 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 20]
    summary(m)
}

analyze_block_21 <- function(d) {
    plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_22 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_23 <- function(d) {
    summary(d)
}

analyze_block_24 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_25 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_26 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 26]
    coef(m)
}

analyze_block_27 <- function(d) {
    predict(m, newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

analyze_block_28 <- function(d) {
    residuals(m)
}

analyze_block_29 <- function(d) {
    plot(residuals(m), main = "Residual Plot", ylab = "Residuals")
}

analyze_block_30 <- function(d) {
    qqnorm(residuals(m))
}

analyze_block_31 <- function(d) {
    boxplot(d$y ~ d$g, main = "Boxplot of y by g", xlab = "Group", ylab = "y")
}

analyze_block_32 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_33 <- function(d) {
    var(d$y)
}

analyze_block_34 <- function(d) {
    sd(d$y)
}

analyze_block_35 <- function(d) {
    IQR(d$y)
}

analyze_block_36 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_37 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
    median(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
    cnt <- sum(d$x1 > 1)                 # [block 39]
    cnt
}

analyze_block_40 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 40]
    summary(m)
}

analyze_block_41 <- function(d) {
    plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_42 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_43 <- function(d) {
    summary(d)
}

analyze_block_44 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_45 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_46 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 46]
    coef(m)
}

analyze_block_47 <- function(d) {
    gm <- tapply(d$y, d$g, mean)       # [block 47]
    gm
}

analyze_block_48 <- function(d) {
    predict(m, newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

analyze_block_49 <- function(d) {
    residuals(m)
}

analyze_block_50 <- function(d) {
    plot(residuals(m), main = "Residual Plot", ylab = "Residuals")
}

analyze_block_51 <- function(d) {
    qqnorm(residuals(m))
}

analyze_block_52 <- function(d) {
    boxplot(d$y ~ d$g, main = "Boxplot of y by g", xlab = "Group", ylab = "y")
}

analyze_block_53 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_54 <- function(d) {
    var(d$y)
}

analyze_block_55 <- function(d) {
    sd(d$y)
}

analyze_block_56 <- function(d) {
    IQR(d$y)
}

analyze_block_57 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_58 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_59 <- function(d) {
    median(d$x3, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
    cnt <- sum(d$x1 > 1)                 # [block 60]
    cnt
}

analyze_block_61 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)        # [block 61]
    mu
}

analyze_block_62 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 62]
    summary(m)
}

analyze_block_63 <- function(d) {
    plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_64 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_65 <- function(d) {
    summary(d)
}

analyze_block_66 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_67 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_68 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 68]
    coef(m)
}

analyze_block_69 <- function(d) {
    predict(m, newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

analyze_block_70 <- function(d) {
    residuals(m)
}

analyze_block_71 <- function(d) {
    plot(residuals(m), main = "Residual Plot", ylab = "Residuals")
}

analyze_block_72 <- function(d) {
    qqnorm(residuals(m))
}

analyze_block_73 <- function(d) {
    boxplot(d$y ~ d$g, main = "Boxplot of y by g", xlab = "Group", ylab = "y")
}

analyze_block_74 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_75 <- function(d) {
    var(d$y)
}

analyze_block_76 <- function(d) {
    sd(d$y)
}

analyze_block_77 <- function(d) {
    IQR(d$y)
}

analyze_block_78 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_79 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_80 <- function(d) {
    median(d$x3, na.rm = TRUE)
}

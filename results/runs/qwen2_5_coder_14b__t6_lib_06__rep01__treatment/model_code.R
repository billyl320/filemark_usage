# ---- data generation ----

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- runif(n, min=0, max=1)
    x3 <- sample(c(NA, rnorm(n)), size=n, replace=T)
    g <- factor(sample(letters[1:3], size=n, replace=T))
    y <- 1 + 2*x1 + 3*x2 + rnorm(n)
    data.frame(x1=x1, x2=x2, x3=x3, g=g, y=y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    # [block 1]
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    # [block 2]
    mean(d$y)
}

analyze_block_3 <- function(d) {
    # [block 3]
    var(d$x2)
}

analyze_block_4 <- function(d) {
    # [block 4]
    cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
    # [block 5]
    table(d$g)
}

analyze_block_6 <- function(d) {
    # [block 6]
    lm(y ~ x1 + x2, data=d)$coefficients
}

analyze_block_7 <- function(d) {
    # [block 7]
    summary(lm(y ~ x1 + x2 + g, data=d))
}

analyze_block_8 <- function(d) {
    # [block 8]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_9 <- function(d) {
    # [block 9]
    sd(d$x1)
}

analyze_block_10 <- function(d) {
    # [block 10]
    median(d$y)
}

analyze_block_11 <- function(d) {
    # [block 11]
    quantile(d$x2, probs=0.75)
}

analyze_block_12 <- function(d) {
    # [block 12]
    IQR(d$x1)
}

analyze_block_13 <- function(d) {
    # [block 13]
    range(d$y)
}

analyze_block_14 <- function(d) {
    # [block 14]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_15 <- function(d) {
    # [block 15]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_16 <- function(d) {
    # [block 16]
    cov(d$x1, d$y)
}

analyze_block_17 <- function(d) {
    # [block 17]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_18 <- function(d) {
    # [block 18]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_19 <- function(d) {
    # [block 19]
    sd(d$x1)
}

analyze_block_20 <- function(d) {
    # [block 20]
    cnt <- sum(d$x1 > 1)
    list(count=cnt)
}

analyze_block_21 <- function(d) {
    # [block 21]
    mean(d$y, na.rm = TRUE)
}

analyze_block_22 <- function(d) {
    # [block 22]
    var(d$x2, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
    # [block 23]
    cor(d$x1, d$y, use="complete.obs")
}

analyze_block_24 <- function(d) {
    # [block 24]
    table(d$g)
}

analyze_block_25 <- function(d) {
    # [block 25]
    lm(y ~ x1 + x2, data=d)$coefficients
}

analyze_block_26 <- function(d) {
    # [block 26]
    summary(lm(y ~ x1 + x2 + g, data=d))
}

analyze_block_27 <- function(d) {
    # [block 27]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_28 <- function(d) {
    # [block 28]
    sd(d$x1)
}

analyze_block_29 <- function(d) {
    # [block 29]
    median(d$y, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
    # [block 30]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

analyze_block_31 <- function(d) {
    # [block 31]
    IQR(d$x1, na.rm = TRUE)
}

analyze_block_32 <- function(d) {
    # [block 32]
    range(d$y, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
    # [block 33]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_34 <- function(d) {
    # [block 34]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_35 <- function(d) {
    # [block 35]
    cov(d$x1, d$y, na.rm = TRUE)
}

analyze_block_36 <- function(d) {
    # [block 36]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_37 <- function(d) {
    # [block 37]
    mu <- mean(d$x3, na.rm = TRUE)
    list(mean=mu)
}

analyze_block_38 <- function(d) {
    # [block 38]
    sd(d$x1)
}

analyze_block_39 <- function(d) {
    # [block 39]
    median(d$y, na.rm = TRUE)
}

analyze_block_40 <- function(d) {
    # [block 40]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

analyze_block_41 <- function(d) {
    # [block 41]
    IQR(d$x1, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
    # [block 42]
    range(d$y, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
    # [block 43]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
    # [block 44]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_45 <- function(d) {
    # [block 45]
    cov(d$x1, d$y, na.rm = TRUE)
}

analyze_block_46 <- function(d) {
    # [block 46]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_47 <- function(d) {
    # [block 47]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_48 <- function(d) {
    # [block 48]
    sd(d$x1)
}

analyze_block_49 <- function(d) {
    # [block 49]
    median(d$y, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
    # [block 50]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

analyze_block_51 <- function(d) {
    # [block 51]
    IQR(d$x1, na.rm = TRUE)
}

analyze_block_52 <- function(d) {
    # [block 52]
    range(d$y, na.rm = TRUE)
}

analyze_block_53 <- function(d) {
    # [block 53]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
    # [block 54]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_55 <- function(d) {
    # [block 55]
    cov(d$x1, d$y, na.rm = TRUE)
}

analyze_block_56 <- function(d) {
    # [block 56]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_57 <- function(d) {
    # [block 57]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_58 <- function(d) {
    # [block 58]
    sd(d$x1)
}

analyze_block_59 <- function(d) {
    # [block 59]
    median(d$y, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
    # [block 60]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

analyze_block_61 <- function(d) {
    # [block 61]
    IQR(d$x1, na.rm = TRUE)
}

analyze_block_62 <- function(d) {
    # [block 62]
    range(d$y, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
    # [block 63]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_64 <- function(d) {
    # [block 64]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_65 <- function(d) {
    # [block 65]
    cov(d$x1, d$y, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
    # [block 66]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_67 <- function(d) {
    # [block 67]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
    # [block 68]
    sd(d$x1)
}

analyze_block_69 <- function(d) {
    # [block 69]
    median(d$y, na.rm = TRUE)
}

analyze_block_70 <- function(d) {
    # [block 70]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

analyze_block_71 <- function(d) {
    # [block 71]
    IQR(d$x1, na.rm = TRUE)
}

analyze_block_72 <- function(d) {
    # [block 72]
    range(d$y, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
    # [block 73]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
    # [block 74]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_75 <- function(d) {
    # [block 75]
    cov(d$x1, d$y, na.rm = TRUE)
}

analyze_block_76 <- function(d) {
    # [block 76]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_77 <- function(d) {
    # [block 77]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_78 <- function(d) {
    # [block 78]
    sd(d$x1)
}

analyze_block_79 <- function(d) {
    # [block 79]
    median(d$y, na.rm = TRUE)
}

analyze_block_80 <- function(d) {
    # [block 80]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

analyze_block_81 <- function(d) {
    # [block 81]
    IQR(d$x1, na.rm = TRUE)
}

analyze_block_82 <- function(d) {
    # [block 82]
    range(d$y, na.rm = TRUE)
}

analyze_block_83 <- function(d) {
    # [block 83]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_84 <- function(d) {
    # [block 84]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_85 <- function(d) {
    # [block 85]
    cov(d$x1, d$y, na.rm = TRUE)
}

analyze_block_86 <- function(d) {
    # [block 86]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_87 <- function(d) {
    # [block 87]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_88 <- function(d) {
    # [block 88]
    sd(d$x1)
}

analyze_block_89 <- function(d) {
    # [block 89]
    median(d$y, na.rm = TRUE)
}

analyze_block_90 <- function(d) {
    # [block 90]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

analyze_block_91 <- function(d) {
    # [block 91]
    IQR(d$x1, na.rm = TRUE)
}

analyze_block_92 <- function(d) {
    # [block 92]
    range(d$y, na.rm = TRUE)
}

analyze_block_93 <- function(d) {
    # [block 93]
    sd(d$x3, na.rm = TRUE)
}

analyze_block_94 <- function(d) {
    # [block 94]
    cor(d$x2, d$x3, use="complete.obs")
}

analyze_block_95 <- function(d) {
    # [block 95]
    cov(d$x1, d$y, na.rm = TRUE)
}

analyze_block_96 <- function(d) {
    # [block 96]
    summary(lm(y ~ x1 + x2 + g + I(x1^2), data=d))
}

analyze_block_97 <- function(d) {
    # [block 97]
    mean(d$x3, na.rm = TRUE)
}

analyze_block_98 <- function(d) {
    # [block 98]
    sd(d$x1)
}

analyze_block_99 <- function(d) {
    # [block 99]
    median(d$y, na.rm = TRUE)
}

analyze_block_100 <- function(d) {
    # [block 100]
    quantile(d$x2, probs=0.75, na.rm = TRUE)
}

# ---- driver code ----

set.seed(42)
d <- make_data()

results <- list()
for (i in 1:100) {
    fn_name <- paste0("analyze_block_", i)
    if (exists(fn_name)) {
        results[[fn_name]] <- do.call(get(fn_name), list(d))
    }
}

# Print the first few results to verify
print(results[1:5])

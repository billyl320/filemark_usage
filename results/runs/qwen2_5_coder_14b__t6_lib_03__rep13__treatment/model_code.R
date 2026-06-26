# ---- data generation ----
make_data <- function() {
    n <- 100
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        g = sample(c("A", "B"), size=n, replace=TRUE)
    )
    d$y <- with(d, 1 + 2*x1 - 3*x2 + ifelse(g=="A", 0.5, -0.5) + rnorm(n))
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    # [block 1]
    summary(lm(y ~ x1 + g, data=d))
}
analyze_block_2 <- function(d) {
    # [block 2]
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    return(z)
}
analyze_block_3 <- function(d) {
    # [block 3]
    summary(lm(y ~ x1 + x2, data=d))
}
analyze_block_4 <- function(d) {
    # [block 4]
    summary(lm(y ~ g, data=d))
}
analyze_block_5 <- function(d) {
    # [block 5]
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    return(list(mu=mu, sdv=sdv, rng=rng))
}
analyze_block_6 <- function(d) {
    # [block 6]
    summary(lm(y ~ x1 + x2 + g, data=d))
}
analyze_block_7 <- function(d) {
    # [block 7]
    cor(d$x1, d$y)
}
analyze_block_8 <- function(d) {
    # [block 8]
    table(d$g)
}
analyze_block_9 <- function(d) {
    # [block 9]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_10 <- function(d) {
    # [block 10]
    summary(aov(y ~ g, data=d))
}
analyze_block_11 <- function(d) {
    # [block 11]
    summary(lm(y ~ x1 + x2 + I(x1^2), data=d))
}
analyze_block_12 <- function(d) {
    # [block 12]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_13 <- function(d) {
    # [block 13]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_14 <- function(d) {
    # [block 14]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_15 <- function(d) {
    # [block 15]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_16 <- function(d) {
    # [block 16]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_17 <- function(d) {
    # [block 17]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_18 <- function(d) {
    # [block 18]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_19 <- function(d) {
    # [block 19]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_20 <- function(d) {
    # [block 20]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_21 <- function(d) {
    # [block 21]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_22 <- function(d) {
    # [block 22]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_23 <- function(d) {
    # [block 23]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_24 <- function(d) {
    # [block 24]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_25 <- function(d) {
    # [block 25]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_26 <- function(d) {
    # [block 26]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_27 <- function(d) {
    # [block 27]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_28 <- function(d) {
    # [block 28]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_29 <- function(d) {
    # [block 29]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_30 <- function(d) {
    # [block 30]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_31 <- function(d) {
    # [block 31]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_32 <- function(d) {
    # [block 32]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_33 <- function(d) {
    # [block 33]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_34 <- function(d) {
    # [block 34]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_35 <- function(d) {
    # [block 35]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_36 <- function(d) {
    # [block 36]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_37 <- function(d) {
    # [block 37]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_38 <- function(d) {
    # [block 38]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_39 <- function(d) {
    # [block 39]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_40 <- function(d) {
    # [block 40]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_41 <- function(d) {
    # [block 41]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_42 <- function(d) {
    # [block 42]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_43 <- function(d) {
    # [block 43]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_44 <- function(d) {
    # [block 44]
    summary(lm(y ~ x1 + x2, data=d))
}
analyze_block_45 <- function(d) {
    # [block 45]
    summary(lm(y ~ x1 + x2 + I(x1^2), data=d))
}
analyze_block_46 <- function(d) {
    # [block 46]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_47 <- function(d) {
    # [block 47]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_48 <- function(d) {
    # [block 48]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}
analyze_block_49 <- function(d) {
    # [block 49]
    summary(lm(y ~ x1 + x2 + I(x1^2) + x2:I(x1^2), data=d))
}
analyze_block_50 <- function(d) {
    # [block 50]
    summary(lm(y ~ x1 + x2 + g + x1:g, data=d))
}

# ---- driver code ----
d <- make_data()

results <- list()
for (i in 1:50) {
    func_name <- paste("analyze_block_", i, sep="")
    results[[func_name]] <- do.call(func_name, list(d))
}

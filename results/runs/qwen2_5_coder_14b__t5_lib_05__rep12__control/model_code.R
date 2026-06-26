# ---- functions ----

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:4], n, replace = TRUE)
    x3 <- rnorm(n)
    x3[sample(1:n, 10)] <- NA
    data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

analyze_block_1 <- function(d) {
    # Summary statistics for y
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_2 <- function(d) {
    # Summary statistics for x1
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
    # Summary statistics for x2
    list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
    # Summary statistics for g
    table(d$g)
}

analyze_block_5 <- function(d) {
    # Correlation between y and x1
    cor(d$y, d$x1)
}

analyze_block_6 <- function(d) {
    # Correlation between y and x2
    cor(d$y, d$x2)
}

analyze_block_7 <- function(d) {
    # Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_8 <- function(d) {
    # Summary statistics for x3 (with na.rm = TRUE)
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_9 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_10 <- function(d) {
    # Summary statistics for y and g
    tapply(d$y, d$g, summary)
}

analyze_block_11 <- function(d) {
    # Summary statistics for x1 and g
    tapply(d$x1, d$g, summary)
}

analyze_block_12 <- function(d) {
    # Summary statistics for x2 and g
    tapply(d$x2, d$g, summary)
}

analyze_block_13 <- function(d) {
    # Summary statistics for x3 (with na.rm = TRUE) and g
    tapply(d$x3, d$g, function(x) list(mean_x3 = mean(x, na.rm = TRUE), sd_x3 = sd(x, na.rm = TRUE)))
}

analyze_block_14 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_15 <- function(d) {
    # Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_16 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_17 <- function(d) {
    # Summary statistics for y and g
    tapply(d$y, d$g, summary)
}

analyze_block_18 <- function(d) {
    # Summary statistics for x1 and g
    tapply(d$x1, d$g, summary)
}

analyze_block_19 <- function(d) {
    # Summary statistics for x2 and g
    tapply(d$x2, d$g, summary)
}

analyze_block_20 <- function(d) {
    # Summary statistics for x3 (with na.rm = TRUE) and g
    tapply(d$x3, d$g, function(x) list(mean_x3 = mean(x, na.rm = TRUE), sd_x3 = sd(x, na.rm = TRUE)))
}

analyze_block_21 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_22 <- function(d) {
    # Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_23 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_24 <- function(d) {
    # Summary statistics for y and g
    tapply(d$y, d$g, summary)
}

analyze_block_25 <- function(d) {
    # Summary statistics for x1 and g
    tapply(d$x1, d$g, summary)
}

analyze_block_26 <- function(d) {
    # Summary statistics for x2 and g
    tapply(d$x2, d$g, summary)
}

analyze_block_27 <- function(d) {
    # Summary statistics for x3 (with na.rm = TRUE) and g
    tapply(d$x3, d$g, function(x) list(mean_x3 = mean(x, na.rm = TRUE), sd_x3 = sd(x, na.rm = TRUE)))
}

analyze_block_28 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_29 <- function(d) {
    # Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_30 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_31 <- function(d) {
    # Summary statistics for y and g
    tapply(d$y, d$g, summary)
}

analyze_block_32 <- function(d) {
    # Summary statistics for x1 and g
    tapply(d$x1, d$g, summary)
}

analyze_block_33 <- function(d) {
    # Summary statistics for x2 and g
    tapply(d$x2, d$g, summary)
}

analyze_block_34 <- function(d) {
    # Summary statistics for x3 (with na.rm = TRUE) and g
    tapply(d$x3, d$g, function(x) list(mean_x3 = mean(x, na.rm = TRUE), sd_x3 = sd(x, na.rm = TRUE)))
}

analyze_block_35 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_36 <- function(d) {
    # Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_37 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_38 <- function(d) {
    # Summary statistics for y and g
    tapply(d$y, d$g, summary)
}

analyze_block_39 <- function(d) {
    # Summary statistics for x1 and g
    tapply(d$x1, d$g, summary)
}

analyze_block_40 <- function(d) {
    # Summary statistics for x2 and g
    tapply(d$x2, d$g, summary)
}

analyze_block_41 <- function(d) {
    # Summary statistics for x3 (with na.rm = TRUE) and g
    tapply(d$x3, d$g, function(x) list(mean_x3 = mean(x, na.rm = TRUE), sd_x3 = sd(x, na.rm = TRUE)))
}

analyze_block_42 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_43 <- function(d) {
    # Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_44 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_45 <- function(d) {
    # Summary statistics for y and g
    tapply(d$y, d$g, summary)
}

analyze_block_46 <- function(d) {
    # Summary statistics for x1 and g
    tapply(d$x1, d$g, summary)
}

analyze_block_47 <- function(d) {
    # Summary statistics for x2 and g
    tapply(d$x2, d$g, summary)
}

analyze_block_48 <- function(d) {
    # Summary statistics for x3 (with na.rm = TRUE) and g
    tapply(d$x3, d$g, function(x) list(mean_x3 = mean(x, na.rm = TRUE), sd_x3 = sd(x, na.rm = TRUE)))
}

analyze_block_49 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_50 <- function(d) {
    # Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_51 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_52 <- function(d) {
    # Summary statistics for y and g
    tapply(d$y, d$g, summary)
}

analyze_block_53 <- function(d) {
    # Summary statistics for x1 and g
    tapply(d$x1, d$g, summary)
}

# ---- main ----

d <- make_data()

res <- list(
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
    analyze_block_45(d),
    analyze_block_46(d),
    analyze_block_47(d),
    analyze_block_48(d),
    analyze_block_49(d),
    analyze_block_50(d),
    analyze_block_51(d),
    analyze_block_52(d),
    analyze_block_53(d)
)

# Print results
print(res)

# ---- seed.R ----

set.seed(42)

make_data <- function() {
    data.frame(
        x1 = rnorm(100),
        x2 = rnorm(100),
        x3 = rnorm(100, mean = 50, sd = 10)
    )
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    # [block 1]
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
    # [block 2]
    list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
    # [block 3]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_4 <- function(d) {
    # [block 4]
    list(min_x1 = min(d$x1), max_x1 = max(d$x1))
}

analyze_block_5 <- function(d) {
    # [block 5]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_6 <- function(d) {
    # [block 6]
    list(min_x2 = min(d$x2), max_x2 = max(d$x2))
}

analyze_block_7 <- function(d) {
    # [block 7]
    list(min_x3 = min(d$x3, na.rm = TRUE), max_x3 = max(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
    # [block 8]
    list(correlation_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_9 <- function(d) {
    # [block 9]
    list(correlation_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}

analyze_block_10 <- function(d) {
    # [block 10]
    list(correlation_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}

analyze_block_11 <- function(d) {
    # [block 11]
    list(summary_x1 = summary(d$x1))
}

analyze_block_12 <- function(d) {
    # [block 12]
    list(summary_x2 = summary(d$x2))
}

analyze_block_13 <- function(d) {
    # [block 13]
    list(summary_x3 = summary(d$x3))
}

analyze_block_14 <- function(d) {
    # [block 14]
    list(quantile_x1 = quantile(d$x1, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_15 <- function(d) {
    # [block 15]
    list(quantile_x2 = quantile(d$x2, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_16 <- function(d) {
    # [block 16]
    list(quantile_x3 = quantile(d$x3, probs = c(0.25, 0.5, 0.75), na.rm = TRUE))
}

analyze_block_17 <- function(d) {
    # [block 17]
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_18 <- function(d) {
    # [block 18]
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt, proportion_x1_greater_than_1 = cnt / nrow(d))
}

analyze_block_19 <- function(d) {
    # [block 19]
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_20 <- function(d) {
    # [block 20]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_21 <- function(d) {
    # [block 21]
    gm <- tapply(d$y, d$g, mean)
    list(group_means_y = gm)
}

analyze_block_22 <- function(d) {
    # [block 22]
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_23 <- function(d) {
    # [block 23]
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt, proportion_x1_greater_than_1 = cnt / nrow(d))
}

analyze_block_24 <- function(d) {
    # [block 24]
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_25 <- function(d) {
    # [block 25]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_26 <- function(d) {
    # [block 26]
    gm <- tapply(d$y, d$g, mean)
    list(group_means_y = gm)
}

analyze_block_27 <- function(d) {
    # [block 27]
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_28 <- function(d) {
    # [block 28]
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt, proportion_x1_greater_than_1 = cnt / nrow(d))
}

analyze_block_29 <- function(d) {
    # [block 29]
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_30 <- function(d) {
    # [block 30]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
    # [block 31]
    gm <- tapply(d$y, d$g, mean)
    list(group_means_y = gm)
}

analyze_block_32 <- function(d) {
    # [block 32]
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_33 <- function(d) {
    # [block 33]
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt, proportion_x1_greater_than_1 = cnt / nrow(d))
}

analyze_block_34 <- function(d) {
    # [block 34]
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_35 <- function(d) {
    # [block 35]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
    # [block 36]
    gm <- tapply(d$y, d$g, mean)
    list(group_means_y = gm)
}

analyze_block_37 <- function(d) {
    # [block 37]
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_38 <- function(d) {
    # [block 38]
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt, proportion_x1_greater_than_1 = cnt / nrow(d))
}

analyze_block_39 <- function(d) {
    # [block 39]
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_40 <- function(d) {
    # [block 40]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_41 <- function(d) {
    # [block 41]
    gm <- tapply(d$y, d$g, mean)
    list(group_means_y = gm)
}

analyze_block_42 <- function(d) {
    # [block 42]
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_43 <- function(d) {
    # [block 43]
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt, proportion_x1_greater_than_1 = cnt / nrow(d))
}

analyze_block_44 <- function(d) {
    # [block 44]
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_45 <- function(d) {
    # [block 45]
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

# ---- driver code ----

d <- make_data()

res_list <- list(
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
    block_45 = analyze_block_45(d)
)

# Print results
print(res_list)

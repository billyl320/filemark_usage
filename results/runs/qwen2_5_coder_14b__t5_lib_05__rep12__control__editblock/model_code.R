# ---- data generation ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:4], size = n, replace = TRUE)
    x3 <- rnorm(n)
    x3[sample(1:n, size = floor(0.2*n))] <- NA
    data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    # Block 1: Summary statistics for y
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_2 <- function(d) {
    # Block 2: Summary statistics for x1
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
    # Block 3: Summary statistics for x2
    list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
    # Block 4: Summary statistics for g
    table(d$g)
}

analyze_block_5 <- function(d) {
    # Block 5: Summary statistics for x3 (with na.rm = TRUE)
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_6 <- function(d) {
    # Block 6: Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_7 <- function(d) {
    # Block 7: Standardize x1 (sdz == 1)
    z <- scale(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_8 <- function(d) {
    # Block 8: Summary statistics for y, x1, and x2
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_9 <- function(d) {
    # Block 9: Summary statistics for y, x1, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         table_g = table(d$g))
}

analyze_block_10 <- function(d) {
    # Block 10: Summary statistics for y, x2, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         table_g = table(d$g))
}

analyze_block_11 <- function(d) {
    # Block 11: Summary statistics for x1, x2, and g
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         table_g = table(d$g))
}

analyze_block_12 <- function(d) {
    # Block 12: Summary statistics for y, x1, x2, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         table_g = table(d$g))
}

analyze_block_13 <- function(d) {
    # Block 13: Summary statistics for y, x1, x3, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_14 <- function(d) {
    # Block 14: Summary statistics for y, x2, x3, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_15 <- function(d) {
    # Block 15: Summary statistics for x1, x2, x3, and g
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_16 <- function(d) {
    # Block 16: Summary statistics for y, x1, x2, x3, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_17 <- function(d) {
    # Block 17: Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_18 <- function(d) {
    # Block 18: Standardize x1 (sdz == 1)
    z <- scale(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_19 <- function(d) {
    # Block 19: Summary statistics for y, x1, and x2
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_20 <- function(d) {
    # Block 20: Summary statistics for y, x1, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         table_g = table(d$g))
}

analyze_block_21 <- function(d) {
    # Block 21: Summary statistics for y, x2, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         table_g = table(d$g))
}

analyze_block_22 <- function(d) {
    # Block 22: Summary statistics for x1, x2, and g
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         table_g = table(d$g))
}

analyze_block_23 <- function(d) {
    # Block 23: Summary statistics for y, x1, x2, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         table_g = table(d$g))
}

analyze_block_24 <- function(d) {
    # Block 24: Summary statistics for y, x1, x3, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_25 <- function(d) {
    # Block 25: Summary statistics for y, x2, x3, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_26 <- function(d) {
    # Block 26: Summary statistics for x1, x2, x3, and g
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_27 <- function(d) {
    # Block 27: Summary statistics for y, x1, x2, x3, and g
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2),
         mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE),
         table_g = table(d$g))
}

analyze_block_28 <- function(d) {
    # Block 28: Linear model y ~ x1 + x2
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_29 <- function(d) {
    # Block 29: Standardize x1 (sdz == 1)
    z <- scale(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_30 <- function(d) {
    # Block 30: Summary statistics for y, x1, and x2
    list(mean_y = mean(d$y), sd_y = sd(d$y),
         mean_x1 = mean(d$x1), sd_x1 = sd(d$x1),
         mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

# ---- driver code ----
set.seed(42)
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
    block_30 = analyze_block_30(d)
)

# Print results
print(results)

# ---- data generation ----

make_data <- function() {
    d <- data.frame(
        x1 = rnorm(100),
        x2 = rbinom(100, 1, 0.5),
        x3 = rnorm(100)
    )
    d$x3[sample(1:100, 10)] <- NA
    return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    # Analysis for block 1
    return(mean(d$x1))
}

analyze_block_2 <- function(d) {
    # Analysis for block 2
    return(sd(d$x1))
}

analyze_block_3 <- function(d) {
    # Analysis for block 3
    return(cor(d$x1, d$x2))
}

analyze_block_4 <- function(d) {
    # Analysis for block 4
    return(mean(d$x2))
}

analyze_block_5 <- function(d) {
    # Analysis for block 5
    return(sum(d$x2 == 1))
}

analyze_block_6 <- function(d) {
    # Analysis for block 6
    return(table(d$x2))
}

analyze_block_7 <- function(d) {
    # Analysis for block 7
    return(length(unique(d$x1)))
}

analyze_block_8 <- function(d) {
    # Analysis for block 8
    return(max(d$x1))
}

analyze_block_9 <- function(d) {
    # Analysis for block 9
    return(min(d$x1))
}

analyze_block_10 <- function(d) {
    # Analysis for block 10
    return(quantile(d$x1, 0.25))
}

analyze_block_11 <- function(d) {
    # Analysis for block 11
    return(quantile(d$x1, 0.75))
}

analyze_block_12 <- function(d) {
    # Analysis for block 12
    return(length(na.omit(d$x3)))
}

analyze_block_13 <- function(d) {
    # Analysis for block 13
    return(sum(is.na(d$x3)))
}

analyze_block_14 <- function(d) {
    # Analysis for block 14
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m))
}

analyze_block_15 <- function(d) {
    # Analysis for block 15: Compute mean of x3 with na.rm = TRUE
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
    # Analysis for block 16: Group-wise summary of y by x2
    return(tapply(d$y, d$x2, mean))
}

analyze_block_17 <- function(d) {
    # Analysis for block 17: Standardize x1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    return(z_x1)
}

analyze_block_18 <- function(d) {
    # Analysis for block 18: Count observations with x1 > 1 (not > 0)
    return(sum(d$x1 > 1))
}

analyze_block_19 <- function(d) {
    # Analysis for block 19: Linear model with interaction
    m <- lm(y ~ x1 * x2, data = d)
    return(coef(m))
}

analyze_block_20 <- function(d) {
    # Analysis for block 20: Residuals from linear model
    m <- lm(y ~ x1 + x2, data = d)
    return(resid(m))
}

analyze_block_21 <- function(d) {
    # Analysis for block 21: Cook's distance for outliers
    m <- lm(y ~ x1 + x2, data = d)
    return(cooks.distance(m))
}

analyze_block_22 <- function(d) {
    # Analysis for block 22: Standardize x3 with na.rm = TRUE
    z_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    return(z_x3)
}

analyze_block_23 <- function(d) {
    # Analysis for block 23: Variance of x1
    return(var(d$x1))
}

analyze_block_24 <- function(d) {
    # Analysis for block 24: Median of x1
    return(median(d$x1))
}

analyze_block_25 <- function(d) {
    # Analysis for block 25: Compute mean of x3 with na.rm = TRUE
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_26 <- function(d) {
    # Analysis for block 26: Group-wise summary of y by x1 (binned)
    d$x1_bin <- cut(d$x1, breaks = 4)
    return(tapply(d$y, d$x1_bin, mean))
}

analyze_block_27 <- function(d) {
    # Analysis for block 27: Standardize x2
    z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
    return(z_x2)
}

analyze_block_28 <- function(d) {
    # Analysis for block 28: Count observations with x1 > 1 (not > 0)
    return(sum(d$x1 > 1))
}

analyze_block_29 <- function(d) {
    # Analysis for block 29: Linear model with polynomial terms
    m <- lm(y ~ poly(x1, 2), data = d)
    return(coef(m))
}

analyze_block_30 <- function(d) {
    # Analysis for block 30: Influence measures from linear model
    m <- lm(y ~ x1 + x2, data = d)
    return(influence.measures(m))
}

analyze_block_31 <- function(d) {
    # Analysis for block 31: Group-wise summary of y by x2 and x3 (binned)
    d$x3_bin <- cut(d$x3, breaks = 4)
    return(tapply(d$y, list(d$x2, d$x3_bin), mean))
}

analyze_block_32 <- function(d) {
    # Analysis for block 32: Standardize x1 and x2
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
    return(data.frame(z_x1, z_x2))
}

analyze_block_33 <- function(d) {
    # Analysis for block 33: Variance of x2
    return(var(d$x2))
}

analyze_block_34 <- function(d) {
    # Analysis for block 34: Median of x2
    return(median(d$x2))
}

analyze_block_35 <- function(d) {
    # Analysis for block 35: Compute mean of x3 with na.rm = TRUE
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
    # Analysis for block 36: Group-wise summary of y by x1 and x2 (binned)
    d$x1_bin <- cut(d$x1, breaks = 4)
    d$x2_bin <- cut(d$x2, breaks = 2)
    return(tapply(d$y, list(d$x1_bin, d$x2_bin), mean))
}

analyze_block_37 <- function(d) {
    # Analysis for block 37: Standardize x3 with na.rm = TRUE
    z_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    return(z_x3)
}

analyze_block_38 <- function(d) {
    # Analysis for block 38: Count observations with x1 > 1 (not > 0)
    return(sum(d$x1 > 1))
}

analyze_block_39 <- function(d) {
    # Analysis for block 39: Linear model with interaction and polynomial terms
    m <- lm(y ~ poly(x1, 2) * x2, data = d)
    return(coef(m))
}

analyze_block_40 <- function(d) {
    # Analysis for block 40: Influence measures from linear model
    m <- lm(y ~ x1 + x2, data = d)
    return(influence.measures(m))
}

analyze_block_41 <- function(d) {
    # Analysis for block 41: Group-wise summary of y by x2 and x3 (binned)
    d$x3_bin <- cut(d$x3, breaks = 4)
    return(tapply(d$y, list(d$x2, d$x3_bin), mean))
}

analyze_block_42 <- function(d) {
    # Analysis for block 42: Standardize x1 and x2
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
    return(data.frame(z_x1, z_x2))
}

analyze_block_43 <- function(d) {
    # Analysis for block 43: Variance of x1
    return(var(d$x1))
}

analyze_block_44 <- function(d) {
    # Analysis for block 44: Median of x1
    return(median(d$x1))
}

analyze_block_45 <- function(d) {
    # Analysis for block 45: Compute mean of x3 with na.rm = TRUE
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_46 <- function(d) {
    # Analysis for block 46: Group-wise summary of y by x1 and x2 (binned)
    d$x1_bin <- cut(d$x1, breaks = 4)
    d$x2_bin <- cut(d$x2, breaks = 2)
    return(tapply(d$y, list(d$x1_bin, d$x2_bin), mean))
}

analyze_block_47 <- function(d) {
    # Analysis for block 47: Standardize x3 with na.rm = TRUE
    z_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    return(z_x3)
}

analyze_block_48 <- function(d) {
    # Analysis for block 48: Count observations with x1 > 1 (not > 0)
    return(sum(d$x1 > 1))
}

analyze_block_49 <- function(d) {
    # Analysis for block 49: Linear model with interaction and polynomial terms
    m <- lm(y ~ poly(x1, 2) * x2, data = d)
    return(coef(m))
}

analyze_block_50 <- function(d) {
    # Analysis for block 50: Influence measures from linear model
    m <- lm(y ~ x1 + x2, data = d)
    return(influence.measures(m))
}

# ---- driver code ----

d <- make_data()
results <- list()

for (i in 1:50) {
    func_name <- paste0("analyze_block_", i)
    results[[func_name]] <- do.call(func_name, list(d))
}

# Print the results
print(results)

# ---- data generation ----

make_data <- function() {
    n <- 1000
    d <- data.frame(
        x1 = rnorm(n, mean = 5, sd = 2),
        x2 = runif(n, min = 0, max = 10),
        g = sample(c("A", "B"), size = n, replace = TRUE)
    )
    
    # Introduce some missing values in x3
    d$x3 <- rnorm(n, mean = 5, sd = 2)
    d$x3[sample(1:n, size = 100)] <- NA
    
    return(d)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
    # Compute the mean of x1
    mu_x1 <- mean(d$x1)
    return(mu_x1)
}

analyze_block_2 <- function(d) {
    # Compute the median of x2
    med_x2 <- median(d$x2)
    return(med_x2)
}

analyze_block_3 <- function(d) {
    # Count observations in group A
    count_A <- sum(d$g == "A")
    return(count_A)
}

analyze_block_4 <- function(d) {
    # Compute the standard deviation of x1
    sd_x1 <- sd(d$x1)
    return(sd_x1)
}

analyze_block_5 <- function(d) {
    # Compute the range of x2
    rng_x2 <- max(d$x2) - min(d$x2)
    return(rng_x2)
}

analyze_block_6 <- function(d) {
    # Count observations in group B
    count_B <- sum(d$g == "B")
    return(count_B)
}

analyze_block_7 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_8 <- function(d) {
    # Compute the median of x1
    med_x1 <- median(d$x1)
    return(med_x1)
}

analyze_block_9 <- function(d) {
    # Count observations with x1 > 5
    count_x1_gt_5 <- sum(d$x1 > 5)
    return(count_x1_gt_5)
}

analyze_block_10 <- function(d) {
    # Compute the standard deviation of x2
    sd_x2 <- sd(d$x2)
    return(sd_x2)
}

analyze_block_11 <- function(d) {
    # Compute the range of x1
    rng_x1 <- max(d$x1) - min(d$x1)
    return(rng_x1)
}

analyze_block_12 <- function(d) {
    # Count observations with x2 > 5
    count_x2_gt_5 <- sum(d$x2 > 5)
    return(count_x2_gt_5)
}

analyze_block_13 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_14 <- function(d) {
    # Fit a linear model y ~ x1 + x2
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
    return(NULL)
}

analyze_block_15 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_16 <- function(d) {
    # Group-wise summary of y by g
    group_summary <- aggregate(y ~ g, data = d, FUN = mean)
    return(group_summary)
}

analyze_block_17 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- scale(d$x1)
    return(z_x1)
}

analyze_block_18 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(count_x1_gt_1)
}

analyze_block_19 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + g
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
    return(NULL)
}

analyze_block_20 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_21 <- function(d) {
    # Group-wise summary of y by g
    group_summary <- aggregate(y ~ g, data = d, FUN = median)
    return(group_summary)
}

analyze_block_22 <- function(d) {
    # Standardize x2 to have mean 0 and sd 1
    z_x2 <- scale(d$x2)
    return(z_x2)
}

analyze_block_23 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(count_x1_gt_1)
}

analyze_block_24 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + g
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
    return(NULL)
}

analyze_block_25 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_26 <- function(d) {
    # Group-wise summary of y by g
    group_summary <- aggregate(y ~ g, data = d, FUN = sd)
    return(group_summary)
}

analyze_block_27 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- scale(d$x1)
    return(z_x1)
}

analyze_block_28 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(count_x1_gt_1)
}

analyze_block_29 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + g
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
    return(NULL)
}

analyze_block_30 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_31 <- function(d) {
    # Group-wise summary of y by g
    group_summary <- aggregate(y ~ g, data = d, FUN = range)
    return(group_summary)
}

analyze_block_32 <- function(d) {
    # Standardize x2 to have mean 0 and sd 1
    z_x2 <- scale(d$x2)
    return(z_x2)
}

analyze_block_33 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(count_x1_gt_1)
}

analyze_block_34 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + g
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
    return(NULL)
}

analyze_block_35 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_36 <- function(d) {
    # Group-wise summary of y by g
    group_summary <- aggregate(y ~ g, data = d, FUN = mean)
    return(group_summary)
}

analyze_block_37 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- scale(d$x1)
    return(z_x1)
}

analyze_block_38 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(count_x1_gt_1)
}

analyze_block_39 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + g
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
    return(NULL)
}

analyze_block_40 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_41 <- function(d) {
    # Group-wise summary of y by g
    group_summary <- aggregate(y ~ g, data = d, FUN = median)
    return(group_summary)
}

analyze_block_42 <- function(d) {
    # Standardize x2 to have mean 0 and sd 1
    z_x2 <- scale(d$x2)
    return(z_x2)
}

analyze_block_43 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(count_x1_gt_1)
}

analyze_block_44 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + g
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
    return(NULL)
}

analyze_block_45 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_46 <- function(d) {
    # Group-wise summary of y by g
    group_summary <- aggregate(y ~ g, data = d, FUN = sd)
    return(group_summary)
}

analyze_block_47 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- scale(d$x1)
    return(z_x1)
}

analyze_block_48 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(count_x1_gt_1)
}

analyze_block_49 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + g
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
    return(NULL)
}

# ---- driver code ----

set.seed(123)

d <- make_data()

results <- list(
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
    analyze_block_49(d)
)

names(results) <- paste0("block_", 1:length(results))

print(results)

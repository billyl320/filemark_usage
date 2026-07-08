# ---- functions ----

make_data <- function() {
    # Generate some sample data
    n <- 100
    d <- data.frame(
        x1 = rnorm(n, mean = 5, sd = 2),
        x2 = runif(n, min = 0, max = 10),
        y = rpois(n, lambda = 3),
        g = sample(c("A", "B", "C"), n, replace = TRUE)
    )
    return(d)
}

analyze_block_1 <- function(d) {
    # Calculate mean of x1
    list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
    # Calculate median of x2
    list(median_x2 = median(d$x2))
}

analyze_block_3 <- function(d) {
    # Calculate standard deviation of y
    list(sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
    # Count number of observations in group A
    list(count_A = sum(d$g == "A"))
}

analyze_block_5 <- function(d) {
    # Calculate correlation between x1 and x2
    list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_6 <- function(d) {
    # Fit a linear model y ~ x1 + x2
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_7 <- function(d) {
    # Calculate the proportion of y > 5
    list(prop_y_gt_5 = mean(d$y > 5))
}

analyze_block_8 <- function(d) {
    # Calculate the range of x1
    list(range_x1 = max(d$x1) - min(d$x1))
}

analyze_block_9 <- function(d) {
    # Calculate the interquartile range of x2
    list(iqr_x2 = IQR(d$x2))
}

analyze_block_10 <- function(d) {
    # Fit a Poisson model to y ~ g
    m <- glm(y ~ g, data = d, family = poisson)
    summary(m)
}

analyze_block_11 <- function(d) {
    # Calculate the proportion of x1 > mean(x1)
    list(prop_x1_gt_mean = mean(d$x1 > mean(d$x1)))
}

analyze_block_12 <- function(d) {
    # Fit a logistic regression model to g ~ x1 + x2
    m <- glm(g ~ x1 + x2, data = d, family = binomial)
    summary(m)
}

analyze_block_13 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_14 <- function(d) {
    # Fit a linear model y ~ x1 + I(x2^2)
    m <- lm(y ~ x1 + I(x2^2), data = d)
    summary(m)
}

analyze_block_15 <- function(d) {
    # Calculate the proportion of observations where g == "A" and y > 3
    list(prop_A_y_gt_3 = mean(d$g == "A" & d$y > 3))
}

analyze_block_16 <- function(d) {
    # Fit a linear model y ~ x1 + x2 + x1:x2
    m <- lm(y ~ x1 + x2 + x1:x2, data = d)
    summary(m)
}

analyze_block_17 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_18 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_19 <- function(d) {
    # Count number of observations where x1 > 1
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_20 <- function(d) {
    # Fit a linear model y ~ x1 + x2 and calculate RMSE
    m <- lm(y ~ x1 + x2, data = d)
    rmse <- sqrt(mean((d$y - predict(m))^2))
    list(rmse = rmse)
}

analyze_block_21 <- function(d) {
    # Calculate mean, sd, and range of x3
    list(mean_x3 = mean(d$x3, na.rm = TRUE),
         sd_x3 = sd(d$x3, na.rm = TRUE),
         range_x3 = max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE))
}

analyze_block_22 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_23 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_24 <- function(d) {
    # Count number of observations where x1 > 1
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_25 <- function(d) {
    # Fit a linear model y ~ x1 + x2 and calculate RMSE
    m <- lm(y ~ x1 + x2, data = d)
    rmse <- sqrt(mean((d$y - predict(m))^2))
    list(rmse = rmse)
}

analyze_block_26 <- function(d) {
    # Calculate mean, sd, and range of x3
    list(mean_x3 = mean(d$x3, na.rm = TRUE),
         sd_x3 = sd(d$x3, na.rm = TRUE),
         range_x3 = max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE))
}

analyze_block_27 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_28 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_29 <- function(d) {
    # Count number of observations where x1 > 1
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_30 <- function(d) {
    # Fit a linear model y ~ x1 + x2 and calculate RMSE
    m <- lm(y ~ x1 + x2, data = d)
    rmse <- sqrt(mean((d$y - predict(m))^2))
    list(rmse = rmse)
}

analyze_block_31 <- function(d) {
    # Calculate mean, sd, and range of x3
    list(mean_x3 = mean(d$x3, na.rm = TRUE),
         sd_x3 = sd(d$x3, na.rm = TRUE),
         range_x3 = max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_33 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_34 <- function(d) {
    # Count number of observations where x1 > 1
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_35 <- function(d) {
    # Fit a linear model y ~ x1 + x2 and calculate RMSE
    m <- lm(y ~ x1 + x2, data = d)
    rmse <- sqrt(mean((d$y - predict(m))^2))
    list(rmse = rmse)
}

analyze_block_36 <- function(d) {
    # Calculate mean, sd, and range of x3
    list(mean_x3 = mean(d$x3, na.rm = TRUE),
         sd_x3 = sd(d$x3, na.rm = TRUE),
         range_x3 = max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_38 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_39 <- function(d) {
    # Count number of observations where x1 > 1
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_40 <- function(d) {
    # Fit a linear model y ~ x1 + x2 and calculate RMSE
    m <- lm(y ~ x1 + x2, data = d)
    rmse <- sqrt(mean((d$y - predict(m))^2))
    list(rmse = rmse)
}

analyze_block_41 <- function(d) {
    # Calculate mean, sd, and range of x3
    list(mean_x3 = mean(d$x3, na.rm = TRUE),
         sd_x3 = sd(d$x3, na.rm = TRUE),
         range_x3 = max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE))
}

analyze_block_42 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_43 <- function(d) {
    # Standardize x1 to have mean 0 and sd 1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(z_x1 = z_x1)
}

analyze_block_44 <- function(d) {
    # Count number of observations where x1 > 1
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_45 <- function(d) {
    # Fit a linear model y ~ x1 + x2 and calculate RMSE
    m <- lm(y ~ x1 + x2, data = d)
    rmse <- sqrt(mean((d$y - predict(m))^2))
    list(rmse = rmse)
}

analyze_block_46 <- function(d) {
    # Calculate mean, sd, and range of x3
    list(mean_x3 = mean(d$x3, na.rm = TRUE),
         sd_x3 = sd(d$x3, na.rm = TRUE),
         range_x3 = max(d$x3, na.rm = TRUE) - min(d$x3, na.rm = TRUE))
}

analyze_block_47 <- function(d) {
    # Calculate the mean of y for each group
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

# ---- main ----

set.seed(123)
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
    block_45 = analyze_block_45(d),
    block_46 = analyze_block_46(d),
    block_47 = analyze_block_47(d)
)

# Print results
print(results)

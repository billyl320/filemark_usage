# ---- functions ----

make_data <- function() {
    n <- 1000
    d <- data.frame(
        y = rnorm(n),
        x1 = rnorm(n),
        x2 = rnorm(n),
        x3 = rnorm(n, mean = NA, sd = 1)
    )
    return(d)
}

analyze_block_1 <- function(d) {
    # Compute the mean of y
    mean_y <- mean(d$y)
    return(mean_y)
}

analyze_block_2 <- function(d) {
    # Compute the standard deviation of x1
    sd_x1 <- sd(d$x1)
    return(sd_x1)
}

analyze_block_3 <- function(d) {
    # Compute the median of x2
    med_x2 <- median(d$x2)
    return(med_x2)
}

analyze_block_4 <- function(d) {
    # Count the number of missing values in x3
    n_missing_x3 <- sum(is.na(d$x3))
    return(n_missing_x3)
}

analyze_block_5 <- function(d) {
    # Compute the correlation between y and x1
    cor_yx1 <- cor(d$y, d$x1)
    return(cor_yx1)
}

analyze_block_6 <- function(d) {
    # Fit a linear model with y as the response and x1 as the predictor
    lm_fit <- lm(y ~ x1, data = d)
    summary(lm_fit)
}

analyze_block_7 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_8 <- function(d) {
    # Count observations with x1 > 1
    n_x1_gt_1 <- sum(d$x1 > 1)
    return(n_x1_gt_1)
}

analyze_block_9 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z_x1 <- d$x1 / sd(d$x1)
    return(z_x1)
}

analyze_block_10 <- function(d) {
    # Compute the range of y
    range_y <- range(d$y)
    return(range_y)
}

# Additional blocks can be added similarly

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(summary(res_6))
print(res_7)
print(res_8)
print(res_9)
print(res_10)

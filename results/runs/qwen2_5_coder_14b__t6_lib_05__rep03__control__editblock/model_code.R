# ---- data generation ----
make_data <- function() {
    d <- data.frame(
        y = rnorm(100),
        x1 = rnorm(100),
        x2 = rnorm(100),
        x3 = c(rnorm(95), NA, NA, NA)
    )
    return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    return(list(z_x1 = z_x1))
}

analyze_block_2 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(list(mean_x3 = mean_x3))
}

analyze_block_3 <- function(d) {
    # Count observations with x1 > 1
    count_x1_gt_1 <- sum(d$x1 > 1)
    return(list(count_x1_gt_1 = count_x1_gt_1))
}

analyze_block_4 <- function(d) {
    # Include x2 in the linear model (y ~ x1 + x2)
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)

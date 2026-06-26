# ---- data generation ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n, mean = 5, sd = 2)
    x2 <- runif(n, min = 0, max = 10)
    x3 <- rpois(n, lambda = 3)
    x3[sample(1:n, size = n/10)] <- NA  # Introduce some missing values
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
    data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE so it is not NA.
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3)
}

analyze_block_2 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE so it is not NA.
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3)
}

analyze_block_18 <- function(d) {
    # Count observations with x1 > 1 (not > 0).
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

analyze_block_38 <- function(d) {
    # Count observations with x1 > 1 (not > 0).
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_38 <- analyze_block_38(d)
res_18 <- analyze_block_18(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_38)
print(res_18)

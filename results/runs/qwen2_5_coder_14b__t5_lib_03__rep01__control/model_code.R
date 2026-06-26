# ---- data generation ----
make_data <- function() {
    n <- 1000
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- runif(n, min = 0, max = 100)
    x3 <- rpois(n, lambda = 5)
    y <- 2 * x1 + 3 * x2 - 4 * x3 + rnorm(n, mean = 0, sd = 10)
    
    # Introduce some NA values in x3 for demonstration
    x3[sample(1:n, size = 50)] <- NA
    
    data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3)
}

analyze_block_2 <- function(d) {
    # Count observations with x1 > 1
    cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
    list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ... (other functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (call other functions as needed)

# Print results for verification
print(res_1)
print(res_2)

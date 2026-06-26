# ---- data generation ----
make_data <- function() {
    n <- 1000
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rpois(n, lambda = 3)
    x3 <- rnorm(n, mean = 100, sd = 20)
    x3[sample(1:n, size = n/10)] <- NA  # Introduce some missing values in x3
    y <- 2 * x1 + 3 * x2 - 4 * x3 + rnorm(n, mean = 0, sd = 5)
    data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    # Analysis for block 1
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
    # Analysis for block 2
    list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_3 <- function(d) {
    # Analysis for block 3
    list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_4 <- function(d) {
    # Analysis for block 4
    list(range_x1 = range(d$x1))
}

analyze_block_5 <- function(d) {
    # Analysis for block 5
    mu <- mean(d$x3, na.rm = TRUE)
    sd <- sd(d$x3, na.rm = TRUE)
    list(mean_x3 = mu, sd_x3 = sd)
}

analyze_block_6 <- function(d) {
    # Analysis for block 6
    list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_7 <- function(d) {
    # Analysis for block 7
    summary(d$x2)
}

analyze_block_8 <- function(d) {
    # Analysis for block 8
    table(d$g)
}

analyze_block_9 <- function(d) {
    # Analysis for block 9
    list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_10 <- function(d) {
    # Analysis for block 10
    list(sd_x3_by_g = tapply(d$x3, d$g, sd, na.rm = TRUE))
}

# Add more analyze_block functions as needed...

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... continue for all other blocks

# Print results to verify
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... continue for all other results

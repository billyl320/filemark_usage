# ---- data generation ----
make_data <- function() {
    n <- 100
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        g = sample(letters[1:3], n, replace = TRUE)
    )
    d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)  # Linear relationship with noise
    d$x3 <- ifelse(runif(n) < 0.2, NA, rnorm(n))  # Introduce some missing values in x3
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_2 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ... (continue for blocks 3 to 50 with the same changes)

analyze_block_61 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

analyze_block_62 <- function(d) {
    group_means <- tapply(d$y, d$g, mean)
    return(group_means)
}

# ... (continue for blocks 63 to 76 with the same changes)

analyze_block_64 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

# ... (continue for blocks 65 to 78 with the same changes)

analyze_block_77 <- function(d) {
    group_means <- tapply(d$y, d$g, mean)
    return(group_means)
}

analyze_block_79 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

# ... (continue for blocks 80 to 95 with the same changes)

analyze_block_86 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (continue for all blocks with the same changes)

# Print results to verify
print(res_1)
print(res_2)
# ... (continue for all results with the same changes)

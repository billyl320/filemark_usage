# ---- data generation ----

make_data <- function() {
    d <- data.frame(
        x1 = rnorm(100),
        x2 = rnorm(100, mean = 5),
        y = rnorm(100, mean = 10)
    )
    # Introduce some missing values in x3
    d$x3 <- ifelse(runif(100) < 0.1, NA, rnorm(100))
    return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    mu_x1 <- mean(d$x1)
    sd_x1 <- sd(d$x1)
    min_x1 <- min(d$x1)
    max_x1 <- max(d$x1)
    list(mu = mu_x1, sd = sd_x1, min = min_x1, max = max_x1)
}

analyze_block_2 <- function(d) {
    mu_x2 <- mean(d$x2)
    sd_x2 <- sd(d$x2)
    min_x2 <- min(d$x2)
    max_x2 <- max(d$x2)
    list(mu = mu_x2, sd = sd_x2, min = min_x2, max = max_x2)
}

analyze_block_3 <- function(d) {
    mu_y <- mean(d$y)
    sd_y <- sd(d$y)
    min_y <- min(d$y)
    max_y <- max(d$y)
    list(mu = mu_y, sd = sd_y, min = min_y, max = max_y)
}

analyze_block_4 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(correlation = cor_xy)
}

analyze_block_5 <- function(d) {
    lm_model <- lm(y ~ x1 + x2, data = d)
    summary(lm_model)
}

analyze_block_6 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    min_x3 <- min(d$x3, na.rm = TRUE)
    max_x3 <- max(d$x3, na.rm = TRUE)
    list(mu = mu_x3, sd = sd_x3, min = min_x3, max = max_x3)
}

analyze_block_7 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    min_x3 <- min(d$x3, na.rm = TRUE)
    max_x3 <- max(d$x3, na.rm = TRUE)
    list(mu = mu_x3, sd = sd_x3, min = min_x3, max = max_x3)
}

analyze_block_8 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(count = cnt_x1_gt_1)
}

analyze_block_9 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    list(count = cnt_x1_gt_1)
}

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

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)

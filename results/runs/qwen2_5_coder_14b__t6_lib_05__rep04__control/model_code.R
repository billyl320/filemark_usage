# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rnorm(n, mean = 30, sd = 5)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
    x3 <- c(rnorm(75, mean = 100, sd = 20), rep(NA, 25))
    g <- sample(c("A", "B"), n, replace = TRUE)
    
    data.frame(x1 = x1, x2 = x2, y = y, x3 = x3, g = g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    d$x1_z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_x1_z = mean(d$x1_z))
}

analyze_block_2 <- function(d) {
    # Count observations with x1 > 1
    count <- sum(d$x1 > 1, na.rm = TRUE)
    list(count_x1_greater_than_1 = count)
}

analyze_block_3 <- function(d) {
    # Compute the mean of x3 with na.rm = TRUE
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mean_x3)
}

analyze_block_4 <- function(d) {
    # Standardize x1 by dividing by sd(x1)
    d$x1_z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz_x1 = sd(d$x1_z))
}

analyze_block_5 <- function(d) {
    # Include x2 in the linear model
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# Additional blocks can be updated similarly

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)

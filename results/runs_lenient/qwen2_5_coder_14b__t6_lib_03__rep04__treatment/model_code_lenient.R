z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
mu <- mean(d$x3)                     # [block 5]
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
m <- lm(y ~ x1, data = d)            # [block 44]
m <- lm(y ~ x1 + x2, data = d)       # [block 44]
m <- lm(y ~ x1, data = d)            # [block 89]
m <- lm(y ~ x1 + x2, data = d)       # [block 89]
mu <- mean(d$x3)                     # [block 95]
mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rnorm(n, mean = 30, sd = 5)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
    x3 <- rnorm(n, mean = 40, sd = 8)
    x3[sample(1:n, n/10)] <- NA  # Introduce some missing values in x3
    data.frame(x1, x2, y, x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    summary(d)
}

analyze_block_2 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
    list(z = z)
}

analyze_block_3 <- function(d) {
    cor(d$x1, d$y) # [block 3]
}

analyze_block_4 <- function(d) {
    lm(y ~ x1 + x2, data = d) # [block 4]
}

# ... (continue for all other blocks)

analyze_block_95 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
# ... (continue for all other blocks)
res_95 <- analyze_block_95(d)

# Print results to verify
print(res_1)
print(res_2)
print(res_3)
print(res_4)
# ... (continue for all other blocks)
print(res_95)

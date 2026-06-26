# ---- data generation ----
make_data <- function() {
    n <- 1000
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:4], size = n, replace = TRUE)
    d <- data.frame(y = y, x1 = x1, x2 = x2, g = g)
    return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)  # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)  # [block 2]
    summary(m)
}

# ... (continue this pattern for all blocks)

analyze_block_95 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)  # [block 95]
    summary(m)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (continue this pattern for all results)

res_95 <- analyze_block_95(d)

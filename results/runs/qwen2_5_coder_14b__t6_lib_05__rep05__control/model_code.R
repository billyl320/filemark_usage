# ---- data generation ----
make_data <- function() {
    n <- 1000
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- x1 + x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:3], n, replace = TRUE)
    x3 <- rnorm(n)
    x3[sample(1:n, size = floor(0.2 * n))] <- NA
    data.frame(x1 = x1, x2 = x2, y = y, g = g, x3 = x3)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_3 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_4 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_5 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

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

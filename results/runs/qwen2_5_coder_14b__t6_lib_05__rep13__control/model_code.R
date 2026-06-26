# ---- data generation ----
make_data <- function() {
    n <- 100
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        x3 = rnorm(n, mean = NA, sd = 1)
    )
    d$x3[sample(1:n, size = 10)] <- NA  # Introduce some missing values in x3
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    summary(d)
}

analyze_block_2 <- function(d) {
    mean(d$x1)
}

analyze_block_3 <- function(d) {
    sd(d$x1)
}

analyze_block_4 <- function(d) {
    cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
    lm(y ~ x1 + x2, data = d)
}

analyze_block_6 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean(z_x1), sd(z_x1))
}

# ... (continue with the rest of the analyze_block functions)

analyze_block_95 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean(z_x1), sd(z_x1))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (continue with the rest of the res assignments)

res_95 <- analyze_block_95(d)

# ---- data generation ----

make_data <- function(n = 100) {
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 3 * x1 + 2 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:4], n, replace = TRUE)
    x3 <- rnorm(n)
    x3[sample(1:n, round(0.1 * n))] <- NA
    data.frame(x1, x2, y, g, x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 1]
    list(coefficients = coef(m), residuals = resid(m))
}

analyze_block_2 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 2]
    list(coefficients = coef(m), residuals = resid(m))
}

# ... (other analyze_block functions remain the same except for the ones mentioned below)

analyze_block_25 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# ... (other analyze_block functions remain the same except for the ones mentioned below)

analyze_block_48 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 48]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 50]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# ... (other analyze_block functions remain the same)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain the same)

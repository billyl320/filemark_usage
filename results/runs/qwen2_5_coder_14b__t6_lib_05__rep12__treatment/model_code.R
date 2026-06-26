# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 1000
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        y = 3 + 2 * d$x1 + 5 * d$x2 + rnorm(n, sd = 2)
    )
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 2]
    coef(m)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_73 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 73]
    sigma <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sigma = sigma)
}

analyze_block_76 <- function(d) {
    cnt <- sum(d$x1 > 1)                     # [block 76]
    cnt
}

# ... (other analyze_block functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain unchanged)

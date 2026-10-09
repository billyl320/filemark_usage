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
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 1)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    d <- data.frame(x1, x2, y, g)
    return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d) # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
    return(z)
}

analyze_block_3 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
    return(mu)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_44 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)       # [block 44]
    summary(m)
}

analyze_block_89 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)       # [block 89]
    summary(m)
}

analyze_block_95 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
    return(mu)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments remain unchanged)
res_95 <- analyze_block_95(d)

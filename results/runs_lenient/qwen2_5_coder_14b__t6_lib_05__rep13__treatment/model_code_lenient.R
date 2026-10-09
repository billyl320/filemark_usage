m <- lm(y ~ x1, data = d)            # [block 2]
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 50]
mu <- mean(d$x3)                     # [block 73]
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
cnt <- sum(d$x1 > 0)                 # [block 76]
cnt <- sum(d$x1 > 1)                 # [block 76]
# ---- data generation ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    d <- data.frame(x1 = x1, x2 = x2, y = y)
    return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)       # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)       # [block 2]
    return(coef(m))
}

# ... (other blocks remain unchanged except for the ones mentioned above)

analyze_block_50 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 50]
    return(z)
}

# ... (other blocks remain unchanged except for the ones mentioned above)

analyze_block_73 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
    return(mu)
}

analyze_block_76 <- function(d) {
    cnt <- sum(d$x1 > 1)                 # [block 76]
    return(cnt)
}

# ... (other blocks remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged)

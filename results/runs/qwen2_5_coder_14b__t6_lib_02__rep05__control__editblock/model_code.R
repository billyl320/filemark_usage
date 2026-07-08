# ---- functions ----

make_data <- function(n = 100) {
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        x3 = rnorm(n, mean = NA),
        g = sample(letters[1:4], n, replace = TRUE)
    )
    d$x3[sample(1:n, 0.1 * n)] <- NA
    return(d)
}

analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m))
}

analyze_block_2 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

# ... (other blocks remain unchanged)

analyze_block_64 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

# ... (other blocks remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged)
res_64 <- analyze_block_64(d)
# ... (other results remain unchanged)

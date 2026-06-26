# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- sample.int(50, 1)
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        y = rnorm(n),
        g = sample(c("A", "B"), n, replace = TRUE)
    )
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    # Compute group means of y by g (mean, not median)
    res <- tapply(d$y, d$g, mean)
    return(res)
}

analyze_block_2 <- function(d) {
    # Standardize x1 by dividing by sd(x1) (so sdz == 1)
    z <- scale(d$x1)
    sdz <- sd(z)
    mnz <- mean(z)
    return(list(sdz = sdz, mnz = mnz))
}

analyze_block_3 <- function(d) {
    # Include x2 in the linear model (y ~ x1 + x2)
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_4 <- function(d) {
    # Count observations with x1 > 1
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

analyze_block_5 <- function(d) {
    # Standardize x1 by dividing by sd(x1) (so sdz == 1)
    z <- scale(d$x1)
    sdz <- sd(z)
    mnz <- mean(z)
    return(list(sdz = sdz, mnz = mnz))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results for verification
print(res_1)
print(res_2)
print(summary(res_3))
print(res_4)
print(res_5)

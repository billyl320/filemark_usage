# ---- functions ----

make_data <- function() {
    n <- sample(20:50, size = 1)
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        y = rnorm(n),
        g = sample(letters[1:3], size = n, replace = TRUE)
    )
    return(d)
}

analyze_block_60 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

analyze_block_62 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    return(gm)
}

analyze_block_64 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m))
}

analyze_block_66 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    sdz <- sd(z)
    mnz <- mean(z)
    return(list(sdz = sdz, mnz = mnz))
}

analyze_block_68 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    return(list(mu = mu, sdv = sdv, rng = rng))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_60 <- analyze_block_60(d)
res_62 <- analyze_block_62(d)
res_64 <- analyze_block_64(d)
res_66 <- analyze_block_66(d)
res_68 <- analyze_block_68(d)

# Print results
print(res_60)  # Count of observations with x1 > 1
print(res_62)  # Group means of y by g
print(res_64)  # Coefficients from linear model (y ~ x1 + x2)
print(res_66)  # Standardized x1 (sdz == 1, mnz is mean of z)
print(res_68)  # Mean, SD, and range of x3 with na.rm = TRUE

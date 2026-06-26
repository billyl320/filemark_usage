# ---- functions ----

make_data <- function() {
    set.seed(42)
    n <- 100
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        x3 = rnorm(n, mean = 5, sd = 2),
        y = rnorm(n),
        g = sample(c("A", "B"), n, replace = TRUE)
    )
    d$x3[sample(1:n, 10)] <- NA  # Introduce some missing values in x3
    return(d)
}

# Analyze block functions

analyze_block_1 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

analyze_block_2 <- function(d) {
    mean_y_by_g <- tapply(d$y, d$g, mean)
    return(mean_y_by_g)
}

analyze_block_3 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    return(coef(m))
}

analyze_block_4 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    sdz <- sd(z)
    mnz <- mean(z)
    return(list(sdz = sdz, mnz = mnz))
}

analyze_block_5 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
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
print(res_1)  # Count of observations with x1 > 1
print(res_2)  # Mean of y by group g
print(res_3)  # Coefficients of the linear model y ~ x1 + x2
print(res_4)  # Standard deviation and mean of standardized x1
print(res_5)  # Mean of x3 with na.rm = TRUE

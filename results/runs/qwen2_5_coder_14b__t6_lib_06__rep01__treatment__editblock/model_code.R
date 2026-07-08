# ---- data generation ----
make_data <- function() {
    n <- 100
    d <- data.frame(
        x1 = rnorm(n, mean = 50, sd = 10),
        x2 = rpois(n, lambda = 3),
        x3 = rnorm(n, mean = 100, sd = 20)
    )
    d$x3[sample(1:n, size = 10)] <- NA  # Introduce some missing values in x3
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    mean_x1 <- mean(d$x1)
    return(mean_x1)
}

analyze_block_2 <- function(d) {
    sd_x1 <- sd(d$x1)
    return(sd_x1)
}

analyze_block_3 <- function(d) {
    median_x1 <- median(d$x1)
    return(median_x1)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_59 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # Corrected standardization
    return(z)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_65 <- function(d) {
    cnt <- sum(d$x1 > 1)  # Corrected threshold
    return(cnt)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_92 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)  # Handled missing values
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    return(list(mu = mu, sdv = sdv, rng = rng))
}

# ... (other analyze_block functions remain unchanged)

analyze_block_95 <- function(d) {
    cnt <- sum(d$x1 > 1)  # Corrected threshold
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments remain unchanged)

res_95 <- analyze_block_95(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# ... (other print statements remain unchanged)

print(res_95)

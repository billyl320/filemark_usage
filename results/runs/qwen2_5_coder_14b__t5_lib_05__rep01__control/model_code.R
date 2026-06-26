# Function to make data
make_data <- function() {
    n <- 500
    set.seed(42)
    x1 <- rnorm(n, mean = 10, sd = 3)
    x2 <- runif(n, min = -10, max = 10)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
    g <- sample(c("A", "B"), n, replace = TRUE)
    d <- data.frame(x1, x2, y, g)
    return(d)
}

# Function to analyze block 1
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    res <- summary(m)$coefficients
    return(res)
}

# Function to analyze block 2
analyze_block_2 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    res <- list(sdz = sd(z), mnz = mean(z))
    return(res)
}

# Function to analyze block 3
analyze_block_3 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    res <- list(mu = mu, sdv = sdv, rng = rng)
    return(res)
}

# Function to analyze block 4
analyze_block_4 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    res <- list(sdz = sd(z), mnz = mean(z))
    return(res)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results
print("Block 1: Linear Model Coefficients")
print(res_1)
print("Block 2: Standardized x1 (sdz == 1)")
print(res_2)
print("Block 3: Mean, SD, and Range of x3 with na.rm = TRUE")
print(res_3)
print("Block 4: Standardized x1 (sdz == 1) again")
print(res_4)

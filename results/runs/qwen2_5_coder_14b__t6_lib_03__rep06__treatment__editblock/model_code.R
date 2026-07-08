# ---- library ----
library(dplyr)

# ---- functions ----

make_data <- function() {
    n <- 1000
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    d <- data.frame(x1, x2, y, g)
    # Introduce missing values in x3
    d$x3 <- ifelse(runif(n) < 0.1, NA, rnorm(n))
    return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_2 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
    return(z)
}

analyze_block_3 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE) # [block 3]
    return(mu)
}

# ... (other blocks remain unchanged except for the ones mentioned above)

analyze_block_44 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d) # [block 44]
    summary(m)
}

# ... (other blocks remain unchanged except for the ones mentioned above)

analyze_block_89 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d) # [block 89]
    summary(m)
}

# ... (other blocks remain unchanged except for the ones mentioned above)

analyze_block_95 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE) # [block 95]
    return(mu)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# ... (print other results as needed)

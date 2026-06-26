# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- runif(n, min = 0, max = 100)
    y <- 3 * x1 + 2 * x2 + rnorm(n, mean = 0, sd = 10)
    g <- sample(letters[1:5], n, replace = TRUE)
    
    data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    res <- list()
    for (group in unique(d$g)) {
        group_data <- d[d$g == group, ]
        res[[group]] <- mean(group_data$y)
    }
    res
}

analyze_block_2 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_3 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

analyze_block_4 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count = cnt)
}

analyze_block_5 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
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
print(res_1)  # Group means of y by g
print(res_2)  # Standardized x1 (sdz == 1)
print(res_3)  # Summary of the linear model with x1 and x2
print(res_4)  # Count of observations with x1 > 1
print(res_5)  # Standardized x1 (sdz == 1)

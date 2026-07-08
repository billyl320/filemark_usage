# ---- library ----
library(dplyr)

# ---- data generation ----
make_data <- function() {
    x1 <- rnorm(100)
    x2 <- runif(100, min = 0, max = 1)
    g <- sample(c("A", "B"), size = 100, replace = TRUE)
    y <- 2 * x1 + 3 * x2 + rnorm(100, sd = 0.5)
    
    data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    d %>%
        group_by(g) %>%
        summarise(mean_y = mean(y), .groups = 'drop')
}

analyze_block_2 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_3 <- function(d) {
    d %>%
        group_by(g) %>%
        summarise(mean_y = mean(y), .groups = 'drop')
}

analyze_block_4 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

# ... Repeat similar changes for all the other blocks ...

analyze_block_95 <- function(d) {
    d %>%
        group_by(g) %>%
        summarise(mean_y = mean(y), .groups = 'drop')
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
# ... Repeat similar changes for all the other blocks ...
res_95 <- analyze_block_95(d)

# Print results to verify
print(res_1)
print(res_2)
print(res_3)
print(res_4)
# ... Repeat similar changes for all the other blocks ...
print(res_95)

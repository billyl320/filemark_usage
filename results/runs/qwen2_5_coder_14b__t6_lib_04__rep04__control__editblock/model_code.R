# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 1000
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- runif(n, min = 0, max = 100)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
    
    data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    list(mean_y_by_g = tapply(d$y, d$g, mean))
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
    list(cnt_x1_gt_1 = cnt)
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

# Print results
print(res_1)
print(res_2)
print(summary(res_3))
print(res_4)
print(res_5)

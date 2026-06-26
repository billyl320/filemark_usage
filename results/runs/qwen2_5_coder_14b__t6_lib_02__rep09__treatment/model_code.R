# ---- generate data ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:3], n, replace = TRUE)
    data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analyze blocks ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    cnt <- sum(d$x1 > 0)                     # [block 2]
    list(count = cnt)
}

analyze_block_3 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 3]
    list(mean_x3 = mu)
}

# ... (other blocks remain unchanged)

analyze_block_47 <- function(d) {
    gm <- tapply(d$y, d$g, mean)             # [block 47]
    list(group_means = gm)
}

# ... (other blocks remain unchanged)

analyze_block_61 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 61]
    list(mean_x3 = mu)
}

# ... (other blocks remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged)

m <- lm(y ~ x1, data = d)            # [block 1]
m <- lm(y ~ x1 + x2, data = d)       # [block 1]
cnt <- sum(d$x1 > 0)                 # [block 20]
cnt <- sum(d$x1 > 1)                 # [block 20]
gm <- tapply(d$y, d$g, median)       # [block 28]
gm <- tapply(d$y, d$g, mean)         # [block 28]
mu <- mean(d$x3)                     # [block 37]
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 5, sd = 2)
    x2 <- rnorm(n, mean = 3, sd = 1.5)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
    g <- sample(letters[1:4], n, replace = TRUE)
    data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)       # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    cor(d$x1, d$y)                      # [block 2]
}

# ... (other analyze_block functions remain unchanged for brevity)

analyze_block_20 <- function(d) {
    cnt <- sum(d$x1 > 1)                 # [block 20]
    list(count = cnt)
}

# ... (other analyze_block functions remain unchanged for brevity)

analyze_block_28 <- function(d) {
    gm <- tapply(d$y, d$g, mean)         # [block 28]
    list(group_means = gm)
}

# ... (other analyze_block functions remain unchanged for brevity)

analyze_block_37 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
    list(mean_x3 = mu)
}

# ... (other analyze_block functions remain unchanged for brevity)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain unchanged for brevity)

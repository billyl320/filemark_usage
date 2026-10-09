mu <- mean(d$x3)                     # [block 5]
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
mu <- mean(d$x3)                     # [block 25]
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
cnt <- sum(d$x1 > 0)                 # [block 38]
cnt <- sum(d$x1 > 1)                 # [block 38]
cnt <- sum(d$x1 > 0)                 # [block 53]
cnt <- sum(d$x1 > 1)                 # [block 53]
# ---- data generation ----
make_data <- function() {
    n <- 1000
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- runif(n, min = 0, max = 100)
    g <- sample(c("A", "B"), size = n, replace = TRUE, prob = c(0.6, 0.4))
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
    
    # Introduce some missing values in x3
    x3 <- ifelse(runif(n) < 0.1, NA, y)
    
    data.frame(x1 = x1, x2 = x2, g = g, y = y, x3 = x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    # [block 1]
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    # [block 2]
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_3 <- function(d) {
    # [block 3]
    boxplot(y ~ g, data = d, main = "Boxplot of y by group")
}

analyze_block_4 <- function(d) {
    # [block 4]
    cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
    # [block 5]
    mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_19 <- function(d) {
    # [block 19]
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_20 <- function(d) {
    # [block 20]
    mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_47 <- function(d) {
    # [block 47]
    z <- scale(d$x1)
    summary(z)
}

analyze_block_48 <- function(d) {
    # [block 48]
    cnt <- sum(d$x1 > 1)                 # [block 53]
    prop <- cnt / nrow(d)
    list(count = cnt, proportion = prop)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_55 <- function(d) {
    # [block 55]
    mu <- mean(d$x3, na.rm = TRUE)       # [block 55]
    sd <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd, range = rng)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (other res assignments remain unchanged)

res_55 <- analyze_block_55(d)

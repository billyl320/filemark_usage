# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rnorm(n, mean = 30, sd = 5)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
    g <- sample(c("A", "B"), n, replace = TRUE)
    data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))  # [block 1]
}

analyze_block_2 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))  # [block 2]
}

# ... (other blocks remain unchanged)

analyze_block_73 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)      # [block 73]
    sd <- sd(d$x3, na.rm = TRUE)
    list(mu = mu, sd = sd)
}

analyze_block_76 <- function(d) {
    cnt <- sum(d$x1 > 1)                # [block 76]
    prop <- cnt / nrow(d)
    list(count = cnt, proportion = prop)
}

# ... (other blocks remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (other results remain unchanged)

res_73 <- analyze_block_73(d)
res_76 <- analyze_block_76(d)
# ... (other results remain unchanged)

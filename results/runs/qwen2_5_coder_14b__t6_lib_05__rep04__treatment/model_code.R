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
  summary(lm(y ~ x1 + x2, data = d)) # [block 1]
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  coef(lm(y ~ x1 + x2, data = d))          # [block 3]
}

# ... (other blocks remain unchanged for brevity)

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 49]
  summary(z)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 50]
  summary(z)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)          # [block 73]
  mu
}

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 76]
  cnt
}

# ... (other blocks remain unchanged for brevity)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged for brevity)

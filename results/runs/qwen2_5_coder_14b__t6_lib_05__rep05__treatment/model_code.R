# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = -3, sd = 4)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  summary(m)
}

# ... (continue with the rest of the analyze_block functions)

analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 65]
  list(z = z)
}

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)          # [block 73]
  list(mu = mu)
}

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 76]
  list(count = cnt)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (continue with the rest of the res assignments)

res_95 <- analyze_block_95(d)

# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(c("A", "B"), n, replace = TRUE)
  d <- data.frame(y = y, x1 = x1, x2 = x2, g = g)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  return(z)
}

# Additional analysis functions for blocks 3 to 95 are omitted for brevity.

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)

# Additional results for blocks 3 to 95 are omitted for brevity.

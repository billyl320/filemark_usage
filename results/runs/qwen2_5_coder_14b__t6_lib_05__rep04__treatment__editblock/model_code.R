# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  
  data.frame(y = y, x1 = x1, x2 = x2, g = sample(c("A", "B"), n, replace = TRUE))
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
  summary(z)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 50]
  summary(m)
}

analyze_block_4 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 73]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_5 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 76]
  cnt
}

# Additional analysis functions can be added similarly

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
print(res_3)
print(res_4)
print(res_5)

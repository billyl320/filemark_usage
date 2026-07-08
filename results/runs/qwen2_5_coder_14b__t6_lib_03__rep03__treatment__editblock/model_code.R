# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 * x1 + 2 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:4], n, replace = TRUE)
  x3 <- rnorm(n)
  x3[sample(1:n, n/10)] <- NA
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(z = z)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 5]
  list(mu = mu)
}

# ... (remaining functions remain the same)

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 44]
  summary(m)
}

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 89]
  summary(m)
}

analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 95]
  list(mu = mu)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (remaining function calls remain the same)
res_95 <- analyze_block_95(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# ... (remaining results printed for verification)
print(res_95)

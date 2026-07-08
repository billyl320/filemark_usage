# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(z = z)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 3]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean) # [block 4]
  list(gm = gm)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2 + g, data = d) # [block 5]
  summary(m)
}

# Additional functions for blocks 6 to 95 can be added similarly
# ...

# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Additional results for blocks 6 to 95 can be added similarly
# ...

# Print results to verify correctness
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)

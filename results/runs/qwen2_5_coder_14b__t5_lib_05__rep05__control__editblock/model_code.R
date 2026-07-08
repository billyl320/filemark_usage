# ---- data generation ----
make_data <- function() {
  n <- 500
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- rnorm(n, mean = 5, sd = 1.5)
  y <- 3 * x1 + 2 * x2 + rnorm(n, mean = 0, sd = 5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)

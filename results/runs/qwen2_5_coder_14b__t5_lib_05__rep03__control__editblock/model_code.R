# ---- data generation ----

make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 + 2 * x1 - 1.5 * x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  x3 <- rnorm(n)
  x3[sample(1:n, size = 100)] <- NA  # Introduce some missing values in x3
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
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

# Additional blocks can be similarly updated if needed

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

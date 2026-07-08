# ---- seed.R ----

# Function to generate synthetic data
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# Analyze blocks
analyze_block_1 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(z = z)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, range_x3 = range_x3)
}

analyze_block_4 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

# ... (other blocks remain unchanged)

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 89]
  list(coefficients = coef(m), summary = summary(m))
}

# ... (other blocks remain unchanged)

analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
  sdv <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, range_x3 = range_x3)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
# ... (other results remain unchanged)


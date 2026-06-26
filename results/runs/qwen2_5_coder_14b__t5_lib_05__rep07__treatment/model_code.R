# ---- seed.R ----

# Function to create synthetic data
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  x3 <- rnorm(n, mean = 40, sd = 8)
  x3[sample(1:n, size = floor(0.2 * n))] <- NA  # Introduce some missing values in x3
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# Analyze different blocks of code
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)          # [block 1]
  list(coefficients = coef(m), summary = summary(m))
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)          # [block 2]
  list(coefficients = coef(m), summary = summary(m))
}

# ... (other analyze_block functions remain unchanged except for the ones mentioned below)

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 25]
  list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# ... (other analyze_block functions remain unchanged except for the ones mentioned below)

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)          # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 50]
  list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# ... (other analyze_block functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain unchanged)

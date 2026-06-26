# ---- seed.R ----

set.seed(42)

# Function to generate random data
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# Analyze blocks
analyze_block_1 <- function(d) {
  # [block 1]
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_2 <- function(d) {
  # [block 2]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_mean = mean(z), z_sd = sd(z))
}

analyze_block_3 <- function(d) {
  # [block 3]
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_4 <- function(d) {
  # [block 4]
  summary(lm(y ~ g, data = d))
}

analyze_block_5 <- function(d) {
  # [block 5]
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ... (remaining blocks with similar changes)

analyze_block_89 <- function(d) {
  # [block 89]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ... (remaining blocks with similar changes)

analyze_block_95 <- function(d) {
  # [block 95]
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
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (remaining blocks with similar changes)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... (remaining blocks with similar changes)

# ---- seed.R ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)  # True model: y = 2x1 + 3x2 + noise
  x3 <- rnorm(n)
  x3[sample(1:n, size = 10)] <- NA  # Introduce missing values in x3
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 2]
  summary(m)
}

# ... (repeat for all other blocks)

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ... (repeat for all other blocks)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (repeat for all other blocks)

# ---- seed.R ----

make_data <- function() {
  # Generate some example data
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  
  # Introduce some missing values in x3
  x3 <- rnorm(n)
  x3[sample(1:n, size = n/10)] <- NA
  
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3, g = sample(c("A", "B"), size = n, replace = TRUE))
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)          # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)          # [block 2]
  summary(m)
}

# ... (other functions remain the same except for the ones mentioned in feedback)

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)         # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)    # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ... (other functions remain the same)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (call other functions as before)

# Print results for verification
print(res_1)
print(res_2)
# ... (print other results as needed)

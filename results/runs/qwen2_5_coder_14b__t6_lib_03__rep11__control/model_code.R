# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n)
  )
  # Introduce some missing values in x3 for testing na.rm functionality
  d$x3 <- rnorm(n)
  d$x3[sample(1:n, n/10)] <- NA
  
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu_x3, sd = sd_x3, range = rng_x3))
}

analyze_block_2 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  return(list(z = z_x1))
}

# ... (other blocks remain unchanged)

analyze_block_95 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu_x3, sd = sd_x3, range = rng_x3))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other blocks remain unchanged)
res_95 <- analyze_block_95(d)

# Print results for verification
print(res_1)
print(res_2)
# ... (other blocks remain unchanged)
print(res_95)

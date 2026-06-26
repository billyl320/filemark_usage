# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(LETTERS[1:3], n, replace = TRUE)
  )
  # Introduce some missing values in x3 for demonstration
  d$x3 <- rnorm(n) * (runif(n) > 0.8)
  
  # Add a response variable y based on x1 and x2 with some noise
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n, sd = 0.5)
  
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu_x3, sd = sd_x3, range = range_x3))
}

analyze_block_2 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  range_x1 <- range(d$x1)
  return(list(mu = mu_x1, sd = sd_x1, range = range_x1))
}

analyze_block_3 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  range_x2 <- range(d$x2)
  return(list(mu = mu_x2, sd = sd_x2, range = range_x2))
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
summary(res_4)
